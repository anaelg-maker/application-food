-- Fichier généré par scripts/generer-seed.mjs : ne pas modifier à la main.
-- Recettes de l'appli (data/recettes-exemple.json).

delete from public.recettes where slug in ('pates-ail-huile-piment', 'tortilla-de-patatas', 'dal-lentilles-corail', 'riz-saute-aux-oeufs', 'borani-banjan', 'oyakodon', 'shakshuka', 'poulet-coco-curry-express', 'soupe-de-legumes-maison', 'chili-sin-carne');

insert into public.ingredients (nom, rayon) values
  ('Blanc de poulet', 'boucherie'),
  ('Yaourt nature', 'frais'),
  ('Ail', 'fruits_legumes'),
  ('Gingembre en poudre', 'epicerie'),
  ('Curry en poudre', 'epicerie'),
  ('Paprika', 'epicerie'),
  ('Cumin', 'epicerie'),
  ('Curcuma', 'epicerie'),
  ('Concentré de tomate', 'epicerie'),
  ('Citron', 'fruits_legumes'),
  ('Tomates concassées', 'epicerie'),
  ('Oignon', 'fruits_legumes'),
  ('Noix de cajou', 'epicerie'),
  ('Beurre', 'frais'),
  ('Crème liquide', 'frais'),
  ('Persil', 'fruits_legumes'),
  ('Ail en poudre', 'epicerie'),
  ('Huile d''olive', 'epicerie'),
  ('Fromage râpé', 'frais'),
  ('Pâte à pizza', 'frais'),
  ('Cheddar en tranches', 'frais'),
  ('Mozzarella', 'frais'),
  ('Coriandre moulue', 'epicerie'),
  ('Piment en flocons', 'epicerie'),
  ('Garam masala', 'epicerie'),
  ('Coulis de tomate', 'epicerie'),
  ('Fromage blanc', 'frais'),
  ('Coriandre fraîche', 'fruits_legumes'),
  ('Miel', 'epicerie'),
  ('Riz basmati', 'epicerie'),
  ('Pâtes courtes', 'epicerie'),
  ('Poivron', 'fruits_legumes'),
  ('Speck', 'boucherie'),
  ('Fromage frais', 'frais'),
  ('Orecchiette', 'epicerie'),
  ('Tomates cerises', 'fruits_legumes'),
  ('Tomates séchées', 'epicerie'),
  ('Courgette', 'fruits_legumes'),
  ('Champignons de Paris', 'fruits_legumes'),
  ('Bouillon cube', 'epicerie'),
  ('Herbes italiennes', 'epicerie'),
  ('Sauce Alfredo', 'epicerie'),
  ('Épinards', 'fruits_legumes'),
  ('Base de pinsa', 'frais'),
  ('Pesto', 'epicerie'),
  ('Mortadelle', 'boucherie'),
  ('Mafaldine', 'epicerie'),
  ('Crème fraîche épaisse', 'frais'),
  ('Burrata', 'frais'),
  ('Parmesan', 'frais'),
  ('Oignon en poudre', 'epicerie'),
  ('Basilic', 'fruits_legumes'),
  ('Spaghetti', 'epicerie'),
  ('Lardons de volaille', 'boucherie'),
  ('Œufs', 'frais'),
  ('Poivre noir', 'epicerie'),
  ('Linguine', 'epicerie'),
  ('Pancetta', 'boucherie'),
  ('Pecorino', 'frais'),
  ('Lentilles corail', 'epicerie'),
  ('Lait de coco', 'epicerie'),
  ('Nouilles chinoises', 'epicerie'),
  ('Pak choï', 'fruits_legumes'),
  ('Sauce soja', 'epicerie'),
  ('Sauce soja noire', 'epicerie'),
  ('Sauce huître', 'epicerie'),
  ('Huile de sésame', 'epicerie'),
  ('Huile de tournesol', 'epicerie'),
  ('Oignon nouveau', 'fruits_legumes'),
  ('Herbes de Provence', 'epicerie'),
  ('Pommes de terre', 'fruits_legumes'),
  ('Poivron rouge', 'fruits_legumes'),
  ('Paprika fumé', 'epicerie'),
  ('Vin blanc', 'epicerie'),
  ('Origan séché', 'epicerie'),
  ('Laurier', 'epicerie'),
  ('Sucre', 'epicerie'),
  ('Yaourt grec', 'frais'),
  ('Feta', 'frais'),
  ('Pain', 'epicerie'),
  ('Persil plat', 'fruits_legumes'),
  ('Menthe fraîche', 'fruits_legumes'),
  ('Boulgour fin', 'epicerie'),
  ('Tomates', 'fruits_legumes'),
  ('Sumac', 'epicerie'),
  ('Pavé de saumon', 'surgeles'),
  ('Gingembre frais', 'fruits_legumes'),
  ('Maïzena', 'epicerie'),
  ('Graines de sésame', 'epicerie'),
  ('Ciboulette', 'fruits_legumes'),
  ('Avocat', 'fruits_legumes'),
  ('Concombre', 'fruits_legumes'),
  ('Mangue', 'fruits_legumes'),
  ('Oignon rouge', 'fruits_legumes'),
  ('Cacahuètes', 'epicerie'),
  ('Sauce soja sucrée', 'epicerie'),
  ('Citron vert', 'fruits_legumes'),
  ('Moutarde', 'epicerie'),
  ('Flocons d''avoine', 'epicerie'),
  ('Banane', 'fruits_legumes'),
  ('Whey', 'epicerie'),
  ('Kiwi', 'fruits_legumes'),
  ('Muesli au chocolat', 'epicerie'),
  ('Chocolat noir', 'epicerie'),
  ('Beurre de cacahuète', 'epicerie'),
  ('Lait', 'frais'),
  ('Skyr', 'frais'),
  ('Fruits rouges', 'surgeles'),
  ('Vinaigre blanc', 'epicerie'),
  ('Piment de Cayenne', 'epicerie'),
  ('Riz rond', 'epicerie'),
  ('Carotte', 'fruits_legumes'),
  ('Patate douce', 'fruits_legumes'),
  ('Pousses de soja', 'fruits_legumes'),
  ('Bœuf émincé', 'boucherie'),
  ('Gochujang', 'epicerie'),
  ('Vinaigre de riz', 'epicerie'),
  ('Brocoli', 'fruits_legumes'),
  ('Pois chiches en conserve', 'epicerie'),
  ('Pain pita', 'epicerie'),
  ('Yaourt végétal nature', 'frais'),
  ('Tahiné', 'epicerie'),
  ('Pignons de pin', 'epicerie'),
  ('Haricots rouges en conserve', 'epicerie'),
  ('Tomates pelées en conserve', 'epicerie'),
  ('Bouillon de légumes', 'epicerie'),
  ('Farine', 'epicerie'),
  ('Pain rassis', 'epicerie'),
  ('Pleurotes', 'fruits_legumes'),
  ('Sirop d''érable', 'epicerie'),
  ('Dés de jambon', 'boucherie'),
  ('Petits pois surgelés', 'surgeles'),
  ('Salade', 'fruits_legumes'),
  ('Nouilles de riz', 'epicerie'),
  ('Sauce piment', 'epicerie'),
  ('Viande hachée', 'boucherie'),
  ('Galettes de riz', 'epicerie'),
  ('Crevettes cuites', 'surgeles'),
  ('Chou rouge', 'fruits_legumes'),
  ('Vermicelles de riz', 'epicerie'),
  ('Hauts de cuisse de poulet', 'boucherie'),
  ('Beurre de cacahuète en poudre', 'epicerie'),
  ('Pulpe de tomate', 'epicerie'),
  ('Riz noir', 'epicerie'),
  ('Pâtes de lentilles corail', 'epicerie'),
  ('Olives noires', 'epicerie'),
  ('Vinaigre balsamique', 'epicerie'),
  ('Bœuf haché 5 %', 'boucherie'),
  ('Piment rouge frais', 'fruits_legumes'),
  ('Passata', 'epicerie'),
  ('Citronnelle', 'fruits_legumes'),
  ('Sauce de poisson', 'epicerie'),
  ('Échalote', 'fruits_legumes'),
  ('Basilic thaï', 'fruits_legumes'),
  ('Sauce nem', 'epicerie'),
  ('Tortillas de blé', 'epicerie'),
  ('Épices mexicaines', 'epicerie'),
  ('Sucre roux', 'epicerie'),
  ('Ketchup', 'epicerie'),
  ('Jalapeño', 'fruits_legumes'),
  ('Cuisses de poulet', 'boucherie'),
  ('Massalé', 'epicerie'),
  ('Poudre de colombo', 'epicerie'),
  ('Piment végétarien', 'fruits_legumes'),
  ('Aubergine', 'fruits_legumes'),
  ('Vinaigre de cidre', 'epicerie'),
  ('Crudités', 'fruits_legumes'),
  ('Agneau', 'boucherie'),
  ('Céleri', 'fruits_legumes'),
  ('Cannelle', 'epicerie'),
  ('Pois chiches secs', 'epicerie'),
  ('Lentilles vertes', 'epicerie'),
  ('Vermicelles', 'epicerie'),
  ('Kimchi', 'frais'),
  ('Poitrine de porc', 'boucherie'),
  ('Poireau', 'fruits_legumes'),
  ('Piment coréen', 'epicerie'),
  ('Fenouil', 'fruits_legumes'),
  ('Pruneaux', 'epicerie'),
  ('Ras el hanout', 'epicerie'),
  ('Safran', 'epicerie'),
  ('Cannelle en bâton', 'epicerie'),
  ('Herbes fraîches', 'fruits_legumes'),
  ('Chou romanesco', 'fruits_legumes'),
  ('Marrons cuits', 'epicerie'),
  ('Muscade', 'epicerie'),
  ('Roquette', 'fruits_legumes')
on conflict (nom) do update set rayon = excluded.rayon;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('poulet-tikka-masala', 'Poulet tikka masala', 'Du poulet mariné au yaourt et aux épices, mijoté dans une sauce tomate onctueuse aux noix de cajou.', 'indienne', 'moyen', 15, 30, 4, 2.1, array['halal', 'sans_gluten']::text[], array['Coupe le poulet en morceaux. Mélange le yaourt avec la moitié des épices, du sel, du poivre, le concentré de tomate, l''ail haché et un trait de jus de citron.', 'Enrobe le poulet de cette marinade et laisse-le au frigo une heure.', 'Fais dorer le poulet à feu vif 10 à 15 minutes, puis mets-le de côté.', 'Dans la même poêle, fais fondre le beurre et revenir l''oignon émincé. Ajoute les tomates, le reste des épices, les noix de cajou et un peu de jus de citron, puis laisse cuire 10 minutes.', 'Mixe la sauce avec un verre d''eau pour la rendre lisse.', 'Remets le poulet dans la sauce, verse la crème, réchauffe quelques minutes et parsème de persil.']::text[], '@unesoeur_quicuisine', 'https://www.tiktok.com/@unesoeur_quicuisine/video/7478668704406883606', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'poulet-tikka-masala');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 600, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pot', null, 1
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Yaourt nature'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Curry en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 9
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 10
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 11
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 12
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Noix de cajou'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 13
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'cl', null, 14
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 15
from public.recettes r, public.ingredients i where r.slug = 'poulet-tikka-masala' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('cheese-naan-poulet', 'Cheese naan au poulet', 'Des petits pains à la poêle fourrés au poulet à la crème et au fromage qui file.', 'indienne', 'facile', 15, 15, 3, 2.4, array['halal']::text[], array['Coupe le poulet en petits dés et assaisonne-le avec le sel, le poivre, le paprika, le curry, l''ail et l''huile.', 'Fais-le cuire à la poêle, puis ajoute la crème et le fromage râpé et mélange.', 'Découpe la pâte à pizza en 6 morceaux. Pose sur chacun une tranche de cheddar, un peu de poulet à la crème et de la mozzarella.', 'Referme chaque morceau en pinçant bien les bords, puis aplatis-le avec la main.', 'Fais cuire les naans à la poêle environ 2 minutes de chaque côté, jusqu''à ce qu''ils soient dorés.']::text[], '@malcomsfood2', 'https://www.tiktok.com/@malcomsfood2/video/7398946171516898592', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'cheese-naan-poulet');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 1
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 2
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Curry en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', null, 5
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Fromage râpé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'rouleau', null, 7
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Pâte à pizza'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'tranche', null, 8
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Cheddar en tranches'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 125, 'g', null, 9
from public.recettes r, public.ingredients i where r.slug = 'cheese-naan-poulet' and i.nom = 'Mozzarella'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('butter-chicken-express', 'Butter chicken express', 'Une version rapide du butter chicken, prête en un quart d''heure, avec du fromage blanc pour l''onctuosité.', 'indienne', 'facile', 5, 15, 2, 2.3, array['halal', 'sans_gluten']::text[], array['Lance la cuisson du riz. Coupe le poulet en morceaux.', 'Fais fondre le beurre dans une poêle et fais-y revenir l''ail haché.', 'Ajoute le poulet et laisse-le dorer quelques minutes de chaque côté, puis saupoudre toutes les épices et mélange.', 'Verse le coulis de tomate, puis le fromage blanc, et remue jusqu''à obtenir une sauce lisse.', 'Ajoute la coriandre ciselée, le miel et la crème, mélange une dernière fois et sers avec le riz.']::text[], '@totocuistot', 'https://www.tiktok.com/@totocuistot/video/7444613708073930006', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'butter-chicken-express');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'filet', null, 0
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Coriandre moulue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Piment en flocons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Garam masala'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', 'idéalement à l''huile d''olive, moins acide', 8
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Coulis de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', 'ou 1 yaourt grec', 9
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Fromage blanc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 10
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 11
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', null, 12
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'pour servir', 13
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-express' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('pates-poivron-speck-fromage-frais', 'Pâtes poivron, speck et fromage frais', 'Un plat italien à petit prix : speck croustillant, poivron fondant et une sauce crémeuse au fromage frais.', 'italienne', 'facile', 5, 15, 3, 1.7, '{}'::text[], array['Coupe le speck en lanières et fais-le dorer à la poêle jusqu''à ce qu''il soit croustillant, puis réserve-le.', 'Coupe le poivron en petits morceaux et fais-le revenir dans la même poêle.', 'Fais cuire les pâtes, en les égouttant un peu avant la fin, et garde une louche d''eau de cuisson.', 'Termine la cuisson des pâtes dans la poêle avec le poivron et l''eau de cuisson.', 'Coupe le feu, ajoute le fromage frais et mélange pour obtenir une sauce crémeuse. Parsème de speck et sers.']::text[], '@micheleelorenzo', 'https://www.tiktok.com/@micheleelorenzo/video/7442659161827069206', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pates-poivron-speck-fromage-frais');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 240, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'pates-poivron-speck-fromage-frais' and i.nom = 'Pâtes courtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pates-poivron-speck-fromage-frais' and i.nom = 'Poivron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', 'ou jambon cru', 2
from public.recettes r, public.ingredients i where r.slug = 'pates-poivron-speck-fromage-frais' and i.nom = 'Speck'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 80, 'g', 'robiola en Italie, type Saint Môret en France', 3
from public.recettes r, public.ingredients i where r.slug = 'pates-poivron-speck-fromage-frais' and i.nom = 'Fromage frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('orecchiette-cremeuses-legumes', 'Orecchiette crémeuses aux légumes', 'Des petites pâtes en sauce crémeuse et épicée, avec tomates, poivron, champignons et épinards.', 'italienne', 'facile', 15, 25, 4, 2.2, array['vegetarien', 'halal', 'casher']::text[], array['Fais cuire les orecchiette dans l''eau salée et garde un verre d''eau de cuisson.', 'Dans une grande poêle, fais fondre le beurre puis revenir l''ail et l''oignon hachés.', 'Ajoute les tomates cerises coupées en deux, les tomates séchées, le poivron et la courgette en lamelles, puis les champignons émincés.', 'Émiette le bouillon cube, ajoute toutes les épices, du sel et du poivre, et mélange bien.', 'Verse l''eau de cuisson, la crème et la sauce Alfredo, puis le fromage râpé, et laisse épaissir quelques minutes.', 'Ajoute les épinards et laisse-les fondre, puis mélange avec les pâtes et sers.']::text[], '@lifewithzee99', 'https://www.tiktok.com/@lifewithzee99/photo/7395812207163985158', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'orecchiette-cremeuses-legumes');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 350, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Orecchiette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Tomates cerises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Tomates séchées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Poivron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', 'facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Champignons de Paris'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif, aux légumes pour rester végétarien', 9
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Bouillon cube'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 10
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Herbes italiennes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 11
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 12
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Piment en flocons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 13
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'cl', null, 14
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'en bocal', 15
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Sauce Alfredo'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 16
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Fromage râpé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'poignée', null, 17
from public.recettes r, public.ingredients i where r.slug = 'orecchiette-cremeuses-legumes' and i.nom = 'Épinards'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('pinsa-pesto-mortadelle-mozzarella', 'Pinsa pesto, mortadelle et mozzarella', 'Une pinsa romaine croustillante garnie de pesto, de mozzarella fondante et de fines tranches de mortadelle.', 'italienne', 'facile', 5, 10, 2, 3.2, '{}'::text[], array['Préchauffe le four à 230 °C.', 'Étale le pesto sur la base de pinsa.', 'Fais-la cuire 8 à 10 minutes, jusqu''à ce que les bords soient dorés.', 'À la sortie du four, ajoute la mozzarella déchirée et les tranches de mortadelle, puis sers aussitôt.']::text[], '@kitcheneatt', 'https://www.tiktok.com/@kitcheneatt/video/7382148136074005793', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pinsa-pesto-mortadelle-mozzarella');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'ou pâte à pizza', 0
from public.recettes r, public.ingredients i where r.slug = 'pinsa-pesto-mortadelle-mozzarella' and i.nom = 'Base de pinsa'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pinsa-pesto-mortadelle-mozzarella' and i.nom = 'Pesto'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 125, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pinsa-pesto-mortadelle-mozzarella' and i.nom = 'Mozzarella'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 80, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pinsa-pesto-mortadelle-mozzarella' and i.nom = 'Mortadelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('pates-pesto-burrata', 'Pâtes pesto et burrata', 'La recette des soirs de flemme : des pâtes nappées de pesto crémeux, avec une burrata entière par-dessus.', 'italienne', 'facile', 2, 12, 2, 2.8, array['vegetarien', 'halal', 'casher']::text[], array['Fais cuire les pâtes et garde un peu d''eau de cuisson.', 'Dans une poêle, fais chauffer le pesto avec un petit peu d''eau de cuisson.', 'Ajoute la crème et mélange pour obtenir une sauce lisse.', 'Mets les pâtes égouttées dans la sauce et remue bien.', 'Sers dans les assiettes, pose une burrata sur chacune, avec un filet d''huile d''olive et du parmesan.']::text[], '@food_lounge_', 'https://www.tiktok.com/@food_lounge_/video/7532806057203174678', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pates-pesto-burrata');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'ou d''autres pâtes', 0
from public.recettes r, public.ingredients i where r.slug = 'pates-pesto-burrata' and i.nom = 'Mafaldine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pates-pesto-burrata' and i.nom = 'Pesto'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pates-pesto-burrata' and i.nom = 'Crème fraîche épaisse'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', 'petites, une par assiette', 3
from public.recettes r, public.ingredients i where r.slug = 'pates-pesto-burrata' and i.nom = 'Burrata'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pates-pesto-burrata' and i.nom = 'Parmesan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pates-pesto-burrata' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('pates-cremeuses-pesto-tomates-cerises', 'Pâtes crémeuses au pesto et tomates cerises', 'Une sauce crème et pesto relevée d''une pointe de piment, avec des tomates cerises qui éclatent en bouche.', 'italienne', 'facile', 5, 15, 4, 1.7, array['vegetarien', 'halal', 'casher']::text[], array['Fais cuire les pâtes dans l''eau salée et garde un demi-verre d''eau de cuisson.', 'Pendant ce temps, fais chauffer l''huile dans une poêle et fais revenir les tomates cerises entières avec l''ail haché 5 à 7 minutes, jusqu''à ce que leur peau éclate.', 'Baisse le feu, ajoute le pesto, la crème, le piment, l''ail et l''oignon en poudre et du poivre, puis laisse frémir 3 à 4 minutes.', 'Ajoute les pâtes et un peu d''eau de cuisson pour bien les enrober.', 'Sale si besoin et sers avec le parmesan râpé et le basilic.']::text[], '@sophia.elms', 'https://www.tiktok.com/@sophia.elms/video/7556310559235362079', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pates-cremeuses-pesto-tomates-cerises');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 340, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Pâtes courtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Tomates cerises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 120, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Pesto'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 25, 'cl', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Piment en flocons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Oignon en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 9
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Parmesan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'facultatif', 10
from public.recettes r, public.ingredients i where r.slug = 'pates-cremeuses-pesto-tomates-cerises' and i.nom = 'Basilic'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('carbonara-lardons-volaille', 'Carbonara aux lardons de volaille', 'La vraie carbonara sans crème, en version sans porc avec des lardons de volaille.', 'italienne', 'facile', 5, 12, 2, 1.5, array['halal']::text[], array['Fais cuire les spaghetti al dente.', 'Fais dorer les lardons dans une poêle bien chaude, sans huile. Retire-les et garde leur graisse.', 'Dans un bol, fouette les jaunes avec le parmesan râpé et beaucoup de poivre.', 'Ajoute la graisse des lardons et un peu d''eau de cuisson, et fouette pour obtenir une crème.', 'Verse les spaghetti bien chauds dans le bol, ajoute les lardons et mélange. Goûte et sale seulement si besoin.']::text[], '@ammey.food', 'https://www.tiktok.com/@ammey.food/video/7505808690453368086', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'carbonara-lardons-volaille');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'carbonara-lardons-volaille' and i.nom = 'Spaghetti'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'carbonara-lardons-volaille' and i.nom = 'Lardons de volaille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', 'seulement les jaunes', 2
from public.recettes r, public.ingredients i where r.slug = 'carbonara-lardons-volaille' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'carbonara-lardons-volaille' and i.nom = 'Parmesan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 4
from public.recettes r, public.ingredients i where r.slug = 'carbonara-lardons-volaille' and i.nom = 'Poivre noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('carbonara-traditionnelle', 'Carbonara traditionnelle', 'La recette romaine : pancetta, jaunes d''œufs, pecorino et parmesan, sans une goutte de crème.', 'italienne', 'moyen', 5, 12, 4, 2, '{}'::text[], array['Fais cuire les linguine dans l''eau peu salée, le fromage et la pancetta salent déjà.', 'Coupe la pancetta en dés et fais-la dorer à la poêle à feu moyen, sans matière grasse.', 'Fouette les jaunes avec le pecorino et le parmesan râpés et le poivre, en ajoutant un peu d''eau de cuisson.', 'Hors du feu, verse les pâtes égouttées dans la poêle avec la pancetta, puis la crème d''œufs, et mélange vite pour que la sauce nappe sans cuire en omelette.', 'Sers aussitôt avec un tour de poivre.']::text[], '@seizemay', 'https://www.tiktok.com/@seizemay/video/7173741628534836486', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'carbonara-traditionnelle');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 320, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'carbonara-traditionnelle' and i.nom = 'Linguine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'carbonara-traditionnelle' and i.nom = 'Pancetta'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'pièce', 'seulement les jaunes', 2
from public.recettes r, public.ingredients i where r.slug = 'carbonara-traditionnelle' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'carbonara-traditionnelle' and i.nom = 'Pecorino'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'carbonara-traditionnelle' and i.nom = 'Parmesan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'carbonara-traditionnelle' and i.nom = 'Poivre noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('dahl-lentilles-corail', 'Dahl de lentilles corail', 'Un plat indien complet et réconfortant, à base de lentilles corail, de tomates et de lait de coco.', 'indienne', 'facile', 10, 25, 3, 1, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Émince l''oignon et rince les lentilles à l''eau froide.', 'Fais revenir l''oignon dans l''huile avec l''ail, les épices et une pincée de sel. Si tu n''as que du curcuma, ça suffit.', 'Ajoute les lentilles, le lait de coco, les tomates, 25 cl d''eau et le bouillon cube émietté.', 'Laisse mijoter 20 minutes en remuant de temps en temps, jusqu''à ce que le dahl soit épais.', 'Sers avec du riz, du pain ou un naan. C''est encore meilleur réchauffé le lendemain.']::text[], '@plansennord', 'https://www.tiktok.com/@plansennord/video/7189301449778564358', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'dahl-lentilles-corail');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 160, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Lentilles corail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 25, 'cl', null, 4
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Lait de coco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'aux légumes pour rester végétarien', 5
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Bouillon cube'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Garam masala'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif', 8
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'pour servir, facultatif', 10
from public.recettes r, public.ingredients i where r.slug = 'dahl-lentilles-corail' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('nouilles-sautees-pak-choi', 'Nouilles sautées au pak choï', 'Un plat chinois express avec un paquet de nouilles, un pak choï et une sauce soja bien parfumée.', 'chinoise', 'facile', 10, 10, 1, 1.8, array['vegetarien', 'sans_lactose']::text[], array['Lave le pak choï et coupe-le en tronçons d''un centimètre et demi. Émince le demi-oignon et hache l''ail.', 'Dans un bol, mélange les deux sauces soja, la sauce huître, 4 cuillères à soupe d''eau, l''huile de sésame et du poivre.', 'Fais cuire les nouilles selon le paquet, égoutte-les et passe-les vite sous l''eau froide.', 'Dans une poêle chaude avec l''huile, fais sauter l''ail et l''oignon 20 secondes, puis le pak choï 3 à 4 minutes.', 'Ajoute les nouilles et la sauce, et remue sans arrêt jusqu''à ce que la sauce soit absorbée. Parsème d''oignon nouveau.']::text[], '@lerizjaune', 'https://www.tiktok.com/@lerizjaune/video/7314723481189502241', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'nouilles-sautees-pak-choi');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 120, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Nouilles chinoises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Pak choï'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2.5, 'c. à soupe', 'claire', 4
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Sauce soja noire'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'ou sauce végétarienne aux champignons', 6
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Sauce huître'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Huile de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif', 9
from public.recettes r, public.ingredients i where r.slug = 'nouilles-sautees-pak-choi' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('one-pot-pasta-tomate-mozza', 'One pot pasta tomate-mozza', 'Tout cuit dans la même poêle : les pâtes absorbent la sauce tomate et deviennent ultra crémeuses avec la mozzarella.', 'italienne', 'facile', 5, 20, 2, 1.6, array['vegetarien', 'halal', 'casher']::text[], array['Émince finement l''oignon et fais-le dorer 5 minutes dans l''huile.', 'Ajoute les tomates cerises, le sel, le poivre, les herbes et l''ail, et laisse cuire 4 minutes.', 'Ajoute le concentré de tomate, la crème et les pâtes crues, puis verse juste assez d''eau pour les couvrir.', 'Laisse cuire une dizaine de minutes en remuant, jusqu''à ce que les pâtes soient cuites et l''eau absorbée.', 'Ajoute une bonne partie de la mozzarella, laisse fondre 2 minutes et mélange. Sers avec le reste de mozzarella, un filet d''huile et du basilic.']::text[], '@papillonmignon', 'https://www.tiktok.com/@papillonmignon/video/7332445135172586785', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'one-pot-pasta-tomate-mozza');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Pâtes courtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif', 1
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Tomates cerises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', null, 4
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 125, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Mozzarella'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Herbes de Provence'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'facultatif', 9
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-tomate-mozza' and i.nom = 'Basilic'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('tortilla-de-patata', 'Tortilla de patata', 'L''omelette espagnole aux pommes de terre et à l''oignon, parfaite avec une salade.', 'espagnole', 'moyen', 15, 30, 4, 0.9, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Épluche les pommes de terre et coupe-les en lamelles fines, d''environ 2 mm. Émince l''oignon.', 'Fais revenir l''oignon dans une bonne quantité d''huile, ajoute les pommes de terre et laisse-les dorer, puis couvre 5 à 10 minutes pour finir la cuisson.', 'Écrase-les grossièrement avec une cuillère.', 'Bats les œufs avec du sel et du poivre dans un grand saladier et ajoute les pommes de terre.', 'Verse le tout dans la poêle huilée et fais cuire quelques minutes à feu moyen.', 'Quand les bords sont pris, retourne la tortilla à l''aide d''une assiette, laisse cuire encore quelques minutes et sers.']::text[], '@guillauminetherond', 'https://www.tiktok.com/@guillauminetherond/video/7351811759163903265', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'tortilla-de-patata');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'tortilla-de-patata' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'tortilla-de-patata' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'gros', 2
from public.recettes r, public.ingredients i where r.slug = 'tortilla-de-patata' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'tortilla-de-patata' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('chakchouka-une-poele', 'Chakchouka en une poêle', 'Des œufs cuits dans une sauce tomate et poivron bien épicée, avec du yaourt frais et de la feta par-dessus.', 'maghrebine', 'facile', 10, 35, 2, 1.6, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Fais revenir l''oignon émincé 5 minutes dans l''huile à feu moyen.', 'Quand il colore, ajoute le poivron en lamelles et les épices, puis verse le vin blanc et laisse mijoter 5 à 8 minutes.', 'Ajoute les tomates, un peu d''eau, l''origan, le laurier, le sucre, du sel et du poivre, et laisse mijoter 15 minutes.', 'Creuse deux trous dans la sauce et casse un œuf dans chacun.', 'Laisse cuire à feu doux jusqu''à ce que le blanc soit pris et que le jaune reste coulant.', 'Garnis de yaourt grec, de feta émiettée et de persil, et sers avec du pain grillé.']::text[], '@laurenbouffe', 'https://www.tiktok.com/@laurenbouffe/video/7231950802812767514', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chakchouka-une-poele');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Poivron rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 2
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Coriandre moulue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Paprika fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'cl', 'facultatif, ou un peu d''eau', 6
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Vin blanc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Origan séché'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'feuille', null, 9
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Laurier'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 10
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 11
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 12
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 13
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Feta'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 14
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 15
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'tranche', 'pour servir', 16
from public.recettes r, public.ingredients i where r.slug = 'chakchouka-une-poele' and i.nom = 'Pain'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('taboule-libanais', 'Taboulé libanais', 'Le vrai taboulé : beaucoup de persil et de menthe, un peu de boulgour, des tomates et du citron.', 'libanaise', 'facile', 25, 0, 4, 1.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Rince le boulgour et laisse-le gonfler 15 minutes dans un peu d''eau froide ou de jus de citron.', 'Lave le persil, retire les tiges et hache les feuilles le plus finement possible. Fais pareil avec la menthe.', 'Cisèle l''oignon et coupe les tomates en tout petits dés.', 'Mets tout dans un saladier avec le boulgour égoutté et le jus du citron.', 'Ajoute l''huile, du sel, du poivre et le sumac, mélange et goûte pour ajuster. Un peu de zeste de citron à la fin, c''est parfait.']::text[], '@cookwithbash', 'https://www.tiktok.com/@cookwithbash/video/7485018723095481622', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'taboule-libanais');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'botte', null, 0
from public.recettes r, public.ingredients i where r.slug = 'taboule-libanais' and i.nom = 'Persil plat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', 'petite', 1
from public.recettes r, public.ingredients i where r.slug = 'taboule-libanais' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'taboule-libanais' and i.nom = 'Boulgour fin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', 'fermes', 3
from public.recettes r, public.ingredients i where r.slug = 'taboule-libanais' and i.nom = 'Tomates'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'jaune, rouge ou nouveau', 4
from public.recettes r, public.ingredients i where r.slug = 'taboule-libanais' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'taboule-libanais' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'taboule-libanais' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', 'facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'taboule-libanais' and i.nom = 'Sumac'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('saumon-teriyaki', 'Saumon teriyaki', 'Des dés de saumon laqués dans une sauce sucrée-salée, servis avec du riz et de l''avocat.', 'japonaise', 'facile', 10, 15, 2, 3.9, array['halal', 'casher', 'sans_lactose', 'leger']::text[], array['Lance la cuisson du riz. Coupe le saumon en cubes.', 'Fais-les revenir 4 à 5 minutes dans une poêle chaude avec l''huile, puis réserve-les.', 'Dans la même poêle, verse la sauce soja, le sucre, le miel, 15 cl d''eau, l''ail et le gingembre râpés, puis la maïzena délayée dans un peu d''eau.', 'Laisse mijoter jusqu''à ce que la sauce devienne sirupeuse.', 'Remets le saumon 2 à 3 minutes pour l''enrober, ajoute le sésame et sers avec le riz, l''avocat et la ciboulette.']::text[], '@unzestepourdeux', 'https://www.tiktok.com/@unzestepourdeux/video/7299136115733204256', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'saumon-teriyaki');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Pavé de saumon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'cl', null, 1
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 4
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'morceau', 'petit', 5
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Gingembre frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Graines de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 9
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Ciboulette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 10
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 11
from public.recettes r, public.ingredients i where r.slug = 'saumon-teriyaki' and i.nom = 'Avocat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('poke-bowl-poulet-mangue', 'Poke bowl poulet mangue', 'Un bol frais et léger : poulet mariné, riz, mangue, avocat et concombre, avec une petite sauce soja-citron vert.', 'hawaienne', 'facile', 20, 10, 2, 3.2, array['halal', 'sans_lactose', 'leger']::text[], array['Coupe le poulet en dés et fais-le mariner au frais avec un peu de sauce soja sucrée, du jus de citron, du sésame et du poivre.', 'Fais cuire le riz.', 'Coupe le concombre, l''oignon rouge, l''avocat et la mangue en petits dés. Concasse les cacahuètes.', 'Fais cuire le poulet à la poêle quelques minutes.', 'Mélange la sauce : une cuillère à café de chaque sauce soja, de jus de citron vert et d''huile de sésame.', 'Dans chaque bol, mets le riz, les crudités, la mangue, l''avocat et le poulet au centre, puis les cacahuètes et la sauce.']::text[], '@chloefitnutrition', 'https://www.tiktok.com/@chloefitnutrition/video/7407523140084960545', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'poke-bowl-poulet-mangue');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Avocat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Concombre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Mangue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Oignon rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Cacahuètes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Sauce soja sucrée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 9
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 10
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Huile de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 11
from public.recettes r, public.ingredients i where r.slug = 'poke-bowl-poulet-mangue' and i.nom = 'Graines de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('poulet-curry-moutarde-pour-un', 'Poulet curry-moutarde pour 1', 'Un repas solo léger et rapide : poulet mijoté dans une sauce curry, moutarde et fromage frais, sur des pâtes.', 'francaise', 'facile', 5, 15, 1, 2.2, array['halal', 'leger']::text[], array['Fais cuire les pâtes, ou prends des pâtes cuites d''avance (elles se gardent 3 à 5 jours au frigo).', 'Coupe le poulet en morceaux et émince l''oignon.', 'Dans une poêle, mets le poulet, l''oignon, l''huile, le curry, le miel et la moutarde, et fais cuire 6 minutes à feu vif en remuant.', 'Ajoute 8 cl d''eau froide et le fromage frais, puis laisse mijoter 7 minutes à feu doux.', 'Verse sur les pâtes. Ajoute les légumes que tu veux à côté.']::text[], '@sossopost', 'https://www.tiktok.com/@sossopost/video/7197827922915265797', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'poulet-curry-moutarde-pour-un');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 80, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'poulet-curry-moutarde-pour-un' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'poulet-curry-moutarde-pour-un' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 2
from public.recettes r, public.ingredients i where r.slug = 'poulet-curry-moutarde-pour-un' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'poulet-curry-moutarde-pour-un' and i.nom = 'Curry en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif', 4
from public.recettes r, public.ingredients i where r.slug = 'poulet-curry-moutarde-pour-un' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', 'à l''ancienne ou classique', 5
from public.recettes r, public.ingredients i where r.slug = 'poulet-curry-moutarde-pour-un' and i.nom = 'Moutarde'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', 'type Saint Môret', 6
from public.recettes r, public.ingredients i where r.slug = 'poulet-curry-moutarde-pour-un' and i.nom = 'Fromage frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', 'soit environ 150 g une fois cuites', 7
from public.recettes r, public.ingredients i where r.slug = 'poulet-curry-moutarde-pour-un' and i.nom = 'Pâtes courtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('porridge-prise-de-masse', 'Porridge prise de masse', 'Un bol de flocons d''avoine à la banane et à la whey, garni de kiwi, de muesli, de chocolat et de beurre de cacahuète.', 'britannique', 'facile', 5, 5, 1, 2.4, array['vegetarien', 'halal', 'casher', 'prise_de_masse']::text[], array['Dans une casserole, mets les flocons d''avoine, la banane écrasée, la whey et de l''eau.', 'Fais chauffer à feu moyen en remuant, et rajoute de l''eau jusqu''à la texture que tu aimes.', 'Verse dans un bol et ajoute le kiwi en rondelles, le muesli et un carré de chocolat.', 'Fais fondre le beurre de cacahuète avec l''autre carré de chocolat 20 secondes au micro-ondes, verse sur le porridge et finis avec un filet de miel.']::text[], '@lfitboys', 'https://www.tiktok.com/@lfitboys/video/7325523708976565536', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'porridge-prise-de-masse');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'porridge-prise-de-masse' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'porridge-prise-de-masse' and i.nom = 'Banane'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'porridge-prise-de-masse' and i.nom = 'Whey'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'porridge-prise-de-masse' and i.nom = 'Kiwi'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'porridge-prise-de-masse' and i.nom = 'Muesli au chocolat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'porridge-prise-de-masse' and i.nom = 'Chocolat noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'porridge-prise-de-masse' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'porridge-prise-de-masse' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('shaker-prise-de-masse', 'Shaker prise de masse', 'Un shake complet à boire en 5 minutes : avoine, banane, fruits rouges, skyr et beurre de cacahuète.', 'americaine', 'facile', 5, 0, 1, 2.8, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'prise_de_masse']::text[], array['Verse le lait dans le blender.', 'Ajoute les flocons d''avoine, le skyr, la whey et le beurre de cacahuète.', 'Ajoute la banane et les fruits rouges.', 'Mixe jusqu''à ce que ce soit bien lisse, en tenant le couvercle, et bois aussitôt.']::text[], '@bourr_', 'https://www.tiktok.com/@bourr_/video/7617178860664130838', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'shaker-prise-de-masse');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'cl', null, 0
from public.recettes r, public.ingredients i where r.slug = 'shaker-prise-de-masse' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 120, 'g', 'sans gluten si besoin', 1
from public.recettes r, public.ingredients i where r.slug = 'shaker-prise-de-masse' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', 'ou petits-suisses', 2
from public.recettes r, public.ingredients i where r.slug = 'shaker-prise-de-masse' and i.nom = 'Skyr'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'shaker-prise-de-masse' and i.nom = 'Whey'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'shaker-prise-de-masse' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'shaker-prise-de-masse' and i.nom = 'Banane'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'shaker-prise-de-masse' and i.nom = 'Fruits rouges'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('riz-poulet-miel-soja', 'Riz poulet miel-soja', 'Un plat de prise de masse simple : poulet aux oignons nouveaux laqué miel, soja et vinaigre, avec du riz.', 'chinoise', 'facile', 10, 15, 1, 2, array['halal', 'sans_lactose', 'prise_de_masse']::text[], array['Lance la cuisson du riz.', 'Coupe le poulet en morceaux, émince les oignons nouveaux et hache l''ail.', 'Fais dorer le poulet dans l''huile, puis ajoute l''ail et le blanc des oignons.', 'Verse le miel, la sauce soja et le vinaigre, et laisse réduire jusqu''à ce que le poulet soit bien laqué.', 'Sers sur le riz avec le vert des oignons. Pour plus ou moins de calories, change la quantité de riz.']::text[], '@stefanechop', 'https://www.tiktok.com/@stefanechop/video/7295848843696983329', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'riz-poulet-miel-soja');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'riz-poulet-miel-soja' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'riz-poulet-miel-soja' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'riz-poulet-miel-soja' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'riz-poulet-miel-soja' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'riz-poulet-miel-soja' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'riz-poulet-miel-soja' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'riz-poulet-miel-soja' and i.nom = 'Vinaigre blanc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 7
from public.recettes r, public.ingredients i where r.slug = 'riz-poulet-miel-soja' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('butter-chicken-proteine', 'Butter chicken protéiné', 'Un butter chicken allégé et riche en protéines, parfait pour préparer ses repas de la semaine.', 'indienne', 'moyen', 20, 35, 5, 2, array['halal', 'sans_gluten', 'prise_de_masse']::text[], array['Coupe le poulet en cubes et fais-le mariner avec le yaourt, 1 cuillère à soupe de garam masala, 1 cuillère à soupe de paprika, la cayenne, du sel et 3 gousses d''ail hachées.', 'Fais dorer le poulet à la poêle jusqu''à ce qu''il soit cuit, puis réserve-le.', 'Dans la même poêle, fais revenir l''oignon haché 5 minutes dans la moitié du beurre, puis ajoute le reste de l''ail.', 'Ajoute les tomates et les noix de cajou et laisse mijoter 15 minutes, puis le cumin, la coriandre, le reste de paprika et de garam masala.', 'Mixe la sauce avec le reste du beurre et le lait jusqu''à ce qu''elle soit lisse.', 'Remets le poulet dans la sauce, laisse mijoter quelques minutes et sers.']::text[], '@stealth_health_life', 'https://www.tiktok.com/@stealth_health_life/video/7148199831423487274', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'butter-chicken-proteine');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 680, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 180, 'g', '0 %', 1
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à café', null, 2
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Garam masala'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à café', 'ou piment du Cachemire', 3
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 4
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Piment de Cayenne'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 9, 'gousse', null, 5
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', 'allégé', 6
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 7
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1.5, 'c. à café', null, 9
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Coriandre moulue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 800, 'g', null, 10
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 11
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Noix de cajou'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 8, 'cl', 'demi-écrémé', 12
from public.recettes r, public.ingredients i where r.slug = 'butter-chicken-proteine' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('bibimbap-cuiseur-riz', 'Bibimbap au cuiseur à riz', 'Le bibimbap coréen sans y passer la soirée : riz, légumes et bœuf mariné cuisent ensemble, puis un œuf et une sauce gochujang.', 'coreenne', 'facile', 20, 25, 4, 2.7, array['halal', 'sans_lactose', 'prise_de_masse']::text[], array['Rince le riz et mets-le dans le cuiseur avec l''eau indiquée.', 'Fais mariner le bœuf avec l''ail haché, la sauce soja, une demi-cuillère de sucre, un trait d''huile de sésame et du poivre.', 'Coupe les légumes en fines tranches et dispose-les avec le bœuf sur le riz, sans mélanger.', 'Lance la cuisson normale du riz.', 'Mélange la sauce : gochujang, une cuillère à café d''huile de sésame, de sucre et de vinaigre.', 'Fais cuire les œufs au plat, mélange doucement le riz et sers chaque bol avec un œuf et la sauce.']::text[], '@mamalindacooks', 'https://www.tiktok.com/@mamalindacooks/video/7505554064604745003', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'bibimbap-cuiseur-riz');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Riz rond'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Patate douce'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Champignons de Paris'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Pousses de soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Épinards'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 7
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 225, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Bœuf émincé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 9
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 10
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 11
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1.5, 'c. à café', null, 12
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Huile de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 13
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Gochujang'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 14
from public.recettes r, public.ingredients i where r.slug = 'bibimbap-cuiseur-riz' and i.nom = 'Vinaigre de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('curry-brocoli-pois-chiches', 'Curry brocoli et pois chiches', 'Un curry végétarien au lait de coco prêt en 30 minutes, qui se garde très bien pour le lendemain.', 'indienne', 'facile', 10, 20, 3, 1.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais revenir l''oignon émincé et l''ail dans l''huile.', 'Ajoute les épices et laisse-les griller une minute. Tu peux les remplacer par une cuillère de pâte de curry.', 'Ajoute les fleurettes de brocoli, les pois chiches et le lait de coco.', 'Laisse mijoter 20 minutes à feu doux, jusqu''à ce que le brocoli soit tendre.', 'Rectifie l''assaisonnement et sers avec un filet de citron vert et de la coriandre, avec du riz ou un naan.']::text[], '@thedailysaby', 'https://www.tiktok.com/@thedailysaby/video/7494554933627407638', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'curry-brocoli-pois-chiches');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Brocoli'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'égouttés', 3
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'cl', null, 4
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Lait de coco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Curry en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'ou curcuma', 8
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Garam masala'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif', 10
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'facultatif', 11
from public.recettes r, public.ingredients i where r.slug = 'curry-brocoli-pois-chiches' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('fatteh-libanais', 'Fatteh libanais', 'Un plat libanais tout simple : pois chiches, pain pita croustillant, sauce au tahiné et huile au paprika.', 'libanaise', 'facile', 15, 10, 4, 1.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Préchauffe le four à 200 °C. Coupe les pitas en morceaux, mélange-les avec 2 cuillères d''huile et fais-les griller une dizaine de minutes.', 'Fais chauffer le reste d''huile et verse-la sur le paprika et les pignons. Laisse infuser au moins 10 minutes.', 'Mélange le yaourt avec le tahiné, l''ail râpé, le jus du demi-citron et une pincée de sel.', 'Dans un plat, écrase grossièrement les pois chiches à la fourchette.', 'Recouvre de pain grillé, puis de sauce, et termine avec l''huile au paprika.']::text[], '@thecheftomy', 'https://www.tiktok.com/@thecheftomy/video/7243812785954589979', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'fatteh-libanais');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', 'égouttés', 0
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Pain pita'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'au soja', 3
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Yaourt végétal nature'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Tahiné'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 5
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Paprika fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'fatteh-libanais' and i.nom = 'Pignons de pin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('lubya-haricots-rouges', 'Lubya, ragoût afghan de haricots rouges', 'Un ragoût afghan réconfortant de haricots rouges à la tomate, au cumin et à la coriandre.', 'afghane', 'facile', 10, 25, 4, 1, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais revenir l''oignon haché dans l''huile, puis l''ail finement haché.', 'Ajoute le cumin et la coriandre, puis le concentré de tomate, et remue une minute.', 'Ajoute les tomates cerises et les tomates pelées, du sel et du poivre.', 'Ajoute les haricots et verse le bouillon juste à hauteur.', 'Laisse mijoter 15 minutes. Sers avec du pain ou du riz, et un peu de yaourt (végétal pour une version vegan).']::text[], '@afghancooks', 'https://www.tiktok.com/@afghancooks/video/7156720389081632042', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'lubya-haricots-rouges');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 800, 'g', 'égouttés', 0
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Haricots rouges en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Coriandre moulue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Tomates cerises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Tomates pelées en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'cl', null, 9
from public.recettes r, public.ingredients i where r.slug = 'lubya-haricots-rouges' and i.nom = 'Bouillon de légumes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('nuggets-pois-chiches', 'Nuggets de pois chiches', 'Des nuggets végétariens au four avec cinq ingrédients et du pain de la veille pour la chapelure.', 'francaise', 'facile', 10, 15, 2, 0.9, array['vegetarien', 'halal', 'casher', 'sans_lactose']::text[], array['Préchauffe le four à 180 °C.', 'Mixe les pois chiches avec l''œuf, les épices, du sel et la farine.', 'Mixe le pain rassis pour en faire de la chapelure.', 'Forme des petits nuggets et roule-les dans la chapelure.', 'Fais-les cuire 10 à 15 minutes au four en les retournant à mi-cuisson.']::text[], '@umain.fr', 'https://www.tiktok.com/@umain.fr/video/7197109113619238149', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'nuggets-pois-chiches');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'égouttés', 0
from public.recettes r, public.ingredients i where r.slug = 'nuggets-pois-chiches' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'nuggets-pois-chiches' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 2
from public.recettes r, public.ingredients i where r.slug = 'nuggets-pois-chiches' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'nuggets-pois-chiches' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'nuggets-pois-chiches' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'tranche', null, 5
from public.recettes r, public.ingredients i where r.slug = 'nuggets-pois-chiches' and i.nom = 'Pain rassis'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('effiloche-pleurotes', 'Effiloché de pleurotes', 'Des pleurotes marinées et rôties qui imitent la viande effilochée, à glisser dans un wrap ou un sandwich.', 'fusion', 'facile', 10, 20, 3, 2.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Préchauffe le four à 180 °C.', 'Effiloche les pleurotes à la main.', 'Mélange l''huile, la sauce soja, le sirop, 2 cuillères à soupe d''eau et les épices.', 'Enrobe bien les pleurotes de cette marinade et étale-les sur une plaque.', 'Fais cuire environ 20 minutes en remuant au bout de 10 minutes, jusqu''à ce qu''elles soient croustillantes dessus.']::text[], '@vicplusgreen', 'https://www.tiktok.com/@vicplusgreen/video/7330637009008020769', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'effiloche-pleurotes');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'effiloche-pleurotes' and i.nom = 'Pleurotes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'effiloche-pleurotes' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'effiloche-pleurotes' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'ou sirop d''agave', 3
from public.recettes r, public.ingredients i where r.slug = 'effiloche-pleurotes' and i.nom = 'Sirop d''érable'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'effiloche-pleurotes' and i.nom = 'Paprika fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'effiloche-pleurotes' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'effiloche-pleurotes' and i.nom = 'Herbes de Provence'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('riz-cantonais', 'Riz cantonais', 'Le classique du restaurant chinois, fait maison en 15 minutes : riz, œufs brouillés, petits pois et dés de jambon.', 'chinoise', 'facile', 10, 15, 2, 1.4, array['sans_gluten', 'sans_lactose']::text[], array['Fais cuire le riz si tu n''as pas de riz de la veille.', 'Dans une poêle bien chaude et huilée, fais cuire les œufs en les brouillant, sans trop les cuire, puis réserve-les.', 'Fais revenir les dés de jambon, puis les petits pois avec l''oignon en petits dés, jusqu''à ce que l''oignon devienne translucide.', 'Ajoute le riz, puis les œufs, et mélange bien pour tout lier.', 'Ajoute un filet d''huile et un trait de vinaigre de riz. Pas besoin de sauce soja dans la recette d''origine.']::text[], '@totocuistot', 'https://www.tiktok.com/@totocuistot/video/7435691447019392288', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'riz-cantonais');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'cuit la veille si possible', 0
from public.recettes r, public.ingredients i where r.slug = 'riz-cantonais' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'riz-cantonais' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', 'ou du poulet', 2
from public.recettes r, public.ingredients i where r.slug = 'riz-cantonais' and i.nom = 'Dés de jambon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'riz-cantonais' and i.nom = 'Petits pois surgelés'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'riz-cantonais' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'riz-cantonais' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif', 6
from public.recettes r, public.ingredients i where r.slug = 'riz-cantonais' and i.nom = 'Vinaigre de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('mercimek-kofte', 'Mercimek köfte', 'Des bouchées turques de lentilles corail et de boulgour, relevées au cumin et aux herbes, à manger froides dans une feuille de salade.', 'turque', 'facile', 20, 20, 4, 0.8, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Fais cuire les lentilles dans deux fois leur volume d''eau environ 15 minutes, jusqu''à ce qu''elles absorbent l''eau.', 'Hors du feu, ajoute le boulgour, mélange, couvre et laisse gonfler 15 minutes.', 'Fais revenir la partie blanche des oignons hachés dans l''huile avec le concentré de tomate.', 'Mélange le tout avec les lentilles, le persil et le vert des oignons hachés, le cumin et du sel.', 'Une fois tiède, forme des petites bouchées allongées en serrant dans ta main. Sers-les dans des feuilles de salade.']::text[], '@macuisineturque', 'https://www.tiktok.com/@macuisineturque/video/7347289664346262817', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'mercimek-kofte');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'mercimek-kofte' and i.nom = 'Lentilles corail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 90, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'mercimek-kofte' and i.nom = 'Boulgour fin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'mercimek-kofte' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'mercimek-kofte' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'mercimek-kofte' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 5
from public.recettes r, public.ingredients i where r.slug = 'mercimek-kofte' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'mercimek-kofte' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'pour servir, facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'mercimek-kofte' and i.nom = 'Salade'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('pad-thai-poulet', 'Pad thaï au poulet', 'Des nouilles de riz sautées au poulet, aux carottes et aux pousses de soja, avec cacahuètes et coriandre.', 'thailandaise', 'facile', 15, 15, 2, 2.4, array['halal', 'sans_lactose']::text[], array['Fais tremper ou cuire les nouilles de riz selon le paquet, puis égoutte-les.', 'Coupe le poulet en lanières, la carotte en bâtonnets, émince l''oignon et l''ail.', 'Fais sauter le poulet dans l''huile de sésame avec l''ail et l''oignon, puis ajoute la carotte.', 'Ajoute les nouilles, la sauce soja, le sucre, du sel et du poivre, et fais sauter 2 minutes.', 'Ajoute les pousses de soja et l''oignon nouveau en fin de cuisson.', 'Sers avec les cacahuètes concassées, la coriandre et un peu de sauce piment.']::text[], '@akazado', 'https://www.tiktok.com/@akazado/video/7332187034129321249', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pad-thai-poulet');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Nouilles de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Pousses de soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 6
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Huile de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 10
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Cacahuètes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 11
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif', 12
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-poulet' and i.nom = 'Sauce piment'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('tajine-kefta-oeufs', 'Tajine de kefta aux œufs', 'Des boulettes de viande épicées mijotées dans une sauce tomate, avec des œufs cuits directement dedans.', 'marocaine', 'moyen', 20, 25, 4, 2, array['halal', 'sans_gluten', 'sans_lactose']::text[], array['Mélange la viande avec un oignon haché, la moitié de l''ail, une cuillère à café de chaque épice, du sel, du poivre, un peu de persil et de coriandre, et un filet d''huile.', 'Forme des boulettes de la taille d''une balle de ping-pong.', 'Dans le tajine ou une sauteuse, fais revenir l''autre oignon haché dans l''huile avec la pulpe des tomates râpées.', 'Ajoute le reste des épices et de l''ail, et une partie des herbes.', 'Pose les boulettes dans la sauce, ajoute de l''eau à hauteur et laisse cuire environ 15 minutes.', 'Casse les œufs entre les boulettes, couvre jusqu''à ce qu''ils soient cuits et parsème de coriandre.']::text[], '@bint.medellin', 'https://www.tiktok.com/@bint.medellin/video/7440559589231234336', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'tajine-kefta-oeufs');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 350, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Viande hachée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 7
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 8
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 10
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Tomates'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 11
from public.recettes r, public.ingredients i where r.slug = 'tajine-kefta-oeufs' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('one-pot-pasta-courgette-citron', 'One pot pasta courgette, citron et yaourt', 'Des pâtes cuites avec les courgettes dans une seule poêle, et une sauce fraîche au yaourt et au citron.', 'italienne', 'facile', 5, 15, 2, 1.4, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Dans une poêle avec l''huile, fais dorer l''ail émincé et les courgettes en dés avec le zeste du citron.', 'Ajoute les pâtes, le bouillon en poudre et 50 cl d''eau.', 'Couvre et laisse cuire en remuant de temps en temps, jusqu''à ce que les pâtes soient cuites.', 'Ajoute le basilic, le jus du citron et le yaourt, mélange, sale, poivre et sers.']::text[], '@the_greenquest', 'https://www.tiktok.com/@the_greenquest/video/7251649111068249370', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'one-pot-pasta-courgette-citron');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-courgette-citron' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 1
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-courgette-citron' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-courgette-citron' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 230, 'g', 'à cuisson rapide', 3
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-courgette-citron' and i.nom = 'Pâtes courtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'en poudre', 4
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-courgette-citron' and i.nom = 'Bouillon de légumes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'type grec', 5
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-courgette-citron' and i.nom = 'Yaourt végétal nature'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 6
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-courgette-citron' and i.nom = 'Basilic'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'one-pot-pasta-courgette-citron' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('rouleaux-printemps-crevettes-mangue', 'Rouleaux de printemps crevettes-mangue', 'Des rouleaux frais aux crudités, crevettes et mangue, avec une sauce cacahuète-soja-citron vert.', 'vietnamienne', 'moyen', 30, 3, 2, 3.4, array['sans_lactose', 'leger']::text[], array['Coupe la carotte, le chou et la mangue en fines lanières. Décortique les crevettes et coupe-les en deux dans l''épaisseur.', 'Plonge les vermicelles 3 minutes dans l''eau bouillante, puis rince-les à l''eau froide.', 'Trempe une galette 10 secondes dans l''eau et pose-la sur un torchon humide.', 'Sur la moitié la plus proche de toi, pose la salade, les crudités, la mangue et les vermicelles. Sur l''autre moitié, pose la menthe et trois demi-crevettes.', 'Roule une fois en serrant bien, rabats les côtés et termine de rouler. Recommence pour les autres.', 'Mélange les ingrédients de la sauce et sers-la avec les rouleaux.']::text[], '@les_recettes_de_margaux', 'https://www.tiktok.com/@les_recettes_de_margaux/video/7475774277694885122', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'rouleaux-printemps-crevettes-mangue');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Galettes de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'pièce', 'grosses', 1
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Crevettes cuites'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'feuille', null, 2
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Salade'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Chou rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Mangue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Vermicelles de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 7
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 8
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Ciboulette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 9
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à café', null, 10
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 11
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Huile de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 12
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 13
from public.recettes r, public.ingredients i where r.slug = 'rouleaux-printemps-crevettes-mangue' and i.nom = 'Piment en flocons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('mafe-allege', 'Mafé allégé', 'Le mafé sénégalais au poulet, aux patates douces et à l''arachide, en version plus légère et riche en protéines.', 'senegalaise', 'moyen', 15, 40, 4, 2.6, array['halal', 'sans_lactose', 'leger']::text[], array['Fais dorer les hauts de cuisse 3 à 4 minutes de chaque côté dans une sauteuse très chaude, puis réserve-les.', 'Mélange le beurre de cacahuète en poudre avec un peu d''eau pour faire une pâte.', 'Fais revenir l''oignon, l''ail et le gingembre hachés, puis verse la pulpe de tomate en grattant le fond.', 'Ajoute le concentré de tomate, la pâte d''arachide, le bouillon émietté et un peu de piment si tu aimes.', 'Ajoute la patate douce en cubes et les épinards, et laisse mijoter jusqu''à ce qu''elle soit à moitié cuite.', 'Remets le poulet, couvre et laisse mijoter jusqu''à ce que tout soit fondant. Sers avec un peu de riz.']::text[], '@swiss_fit.cook', 'https://www.tiktok.com/@swiss_fit.cook/video/7423049150750674208', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'mafe-allege');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'kg', null, 0
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Hauts de cuisse de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Patate douce'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Épinards'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', 'ou 2 c. à soupe de beurre de cacahuète', 3
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Beurre de cacahuète en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Pulpe de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 7
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'morceau', 'ou 1 c. à café en poudre', 8
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Gingembre frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'de volaille', 9
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Bouillon cube'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 10
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'facultatif', 11
from public.recettes r, public.ingredients i where r.slug = 'mafe-allege' and i.nom = 'Riz noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('salade-pates-grecque-proteinee', 'Salade de pâtes à la grecque protéinée', 'Une salade grecque plus nourrissante avec des pâtes de lentilles corail et des pois chiches, idéale pour la semaine.', 'grecque', 'facile', 15, 10, 2, 2.6, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'leger']::text[], array['Fais cuire les pâtes selon le paquet et laisse-les refroidir.', 'Coupe le concombre, les tomates et l''oignon, dénoyaute les olives, et mets tout dans un saladier.', 'Ajoute la feta en dés, les pois chiches et les pâtes.', 'Mélange la moutarde, le miel, l''huile, le vinaigre, le jus du demi-citron, l''origan, du sel et du poivre.', 'Verse sur la salade et mélange.']::text[], '@saskinax', 'https://www.tiktok.com/@saskinax/video/7234555834569592090', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'salade-pates-grecque-proteinee');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 120, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Pâtes de lentilles corail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'petit', 1
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Concombre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Tomates cerises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'petit', 3
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Oignon rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'pièce', 'kalamata', 4
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Olives noires'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Feta'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'égouttés', 6
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Moutarde'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 10
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Vinaigre balsamique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 11
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 12
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-grecque-proteinee' and i.nom = 'Origan séché'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('chili-con-carne-leger', 'Chili con carne léger', 'Un chili à la viande maigre, aux haricots rouges et au poivron, environ 230 kcal la portion.', 'texmex', 'facile', 10, 25, 4, 1.8, array['halal', 'sans_gluten', 'sans_lactose', 'leger']::text[], array['Coupe l''oignon, le poivron et le piment en dés. Mets des gants pour le piment.', 'Fais revenir les légumes 5 minutes dans une cuillère d''huile à feu moyen.', 'Assaisonne avec sel, poivre, ail, paprika et cayenne.', 'Pousse les légumes sur le côté, ajoute le reste d''huile et fais dorer la viande, puis mélange le tout.', 'Ajoute le concentré de tomate et la passata et laisse mijoter 15 minutes.', 'Ajoute les haricots quelques minutes avant la fin. Sers avec du riz ou des nachos.']::text[], '@adamdonnellyfitness', 'https://www.tiktok.com/@adamdonnellyfitness/video/7426782788386409761', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chili-con-carne-leger');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Bœuf haché 5 %'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', 'égouttés', 1
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Haricots rouges en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Poivron rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Piment rouge frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Passata'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 9
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 10
from public.recettes r, public.ingredients i where r.slug = 'chili-con-carne-leger' and i.nom = 'Piment de Cayenne'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('bo-bun-maison', 'Bo bun maison', 'Le bol vietnamien : vermicelles, crudités, herbes fraîches, bœuf sauté à la citronnelle et échalotes frites.', 'vietnamienne', 'moyen', 30, 10, 4, 3.3, array['halal', 'sans_lactose', 'leger']::text[], array['Coupe le bœuf en fines lamelles et fais-le mariner avec la citronnelle, l''ail et l''oignon hachés, le sel, le poivre, le curcuma, les sauces poisson et huître et 2 cuillères d''huile.', 'Fais cuire les vermicelles selon le paquet, rince-les et égoutte-les.', 'Coupe la carotte, la salade et le concombre, et cisèle les herbes.', 'Fais frire les échalotes émincées dans le reste d''huile jusqu''à ce qu''elles soient dorées, puis égoutte-les.', 'Fais sauter le bœuf 2 minutes dans l''huile des échalotes.', 'Dans chaque bol, mets les vermicelles, les crudités, les herbes, le bœuf, les échalotes et les cacahuètes. Chacun arrose de sauce nem.']::text[], '@cooking.with.morgane', 'https://www.tiktok.com/@cooking.with.morgane/video/7395597625979931937', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'bo-bun-maison');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', 'tendre', 0
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Bœuf émincé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'tige', null, 1
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Citronnelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Sauce de poisson'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Sauce huître'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 8, 'cl', null, 7
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 350, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Vermicelles de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 9
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Échalote'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 10
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'feuille', null, 11
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Salade'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.25, 'pièce', null, 12
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Concombre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 13
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'branche', null, 14
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Basilic thaï'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', null, 15
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 16
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Pousses de soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'flacon', null, 17
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Sauce nem'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 18
from public.recettes r, public.ingredients i where r.slug = 'bo-bun-maison' and i.nom = 'Cacahuètes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('burrito-facon-chipotle', 'Burrito façon Chipotle', 'Le burrito généreux à la maison : viande effilochée, riz, haricots, guacamole, pico de gallo et fromage.', 'mexicaine', 'moyen', 30, 45, 4, 3.3, array['halal', 'prise_de_masse']::text[], array['Fais revenir la viande dans l''huile avec l''oignon et l''ail, puis ajoute les épices, le sucre, le laurier, le ketchup, le coulis et de l''eau à hauteur.', 'Couvre et laisse cuire à feu doux 40 minutes pour le poulet, 1 h 30 à 2 h pour le bœuf, puis effiloche la viande.', 'Pendant ce temps, fais cuire le riz.', 'Pour le pico de gallo, mélange les tomates, une échalote et le jalapeño en petits dés, avec un filet d''huile, du sel et du jus de citron.', 'Pour le guacamole, écrase les avocats avec le reste du citron vert, l''autre échalote hachée, la coriandre, du sel et du poivre.', 'Garnis chaque tortilla de riz, viande, haricots, salade, fromage, crème et des deux sauces, puis roule-la bien serrée.']::text[], '@hungrymarine', 'https://www.tiktok.com/@hungrymarine/video/7298797420249484576', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'burrito-facon-chipotle');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', 'grandes', 0
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Tortillas de blé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 600, 'g', 'ou bœuf', 1
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Épices mexicaines'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Sucre roux'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'feuille', null, 4
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Laurier'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 5
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Ketchup'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Coulis de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 9
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 10
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Haricots rouges en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 11
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Fromage râpé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'feuille', null, 12
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Salade'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 13
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Crème fraîche épaisse'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 14
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Avocat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 15
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 16
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Tomates'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 17
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Échalote'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 18
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Jalapeño'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 19
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 20
from public.recettes r, public.ingredients i where r.slug = 'burrito-facon-chipotle' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('colombo-poulet', 'Colombo de poulet', 'Le plat antillais au poulet mariné aux épices colombo, avec aubergines et pommes de terre dans une sauce bien épaisse.', 'antillaise', 'moyen', 20, 50, 4, 2, array['halal', 'sans_gluten', 'sans_lactose', 'prise_de_masse']::text[], array['Fais mariner le poulet avec le jus d''un citron et demi, le massalé, la poudre de colombo, l''ail, les piments, une cuillère de sel et un filet d''huile, idéalement la veille ou au moins 2 heures.', 'Fais chauffer l''huile dans une cocotte et fais revenir le poulet. Tu peux ajouter un oignon.', 'Ajoute un peu d''eau et laisse cuire 20 minutes, en rajoutant de l''eau si ça sèche.', 'Ajoute les aubergines en morceaux quand le poulet est cuit, et laisse cuire 15 minutes.', 'Ajoute les pommes de terre en cubes et laisse cuire encore 15 minutes.', 'Arrose du jus du demi-citron restant et sers avec du riz.']::text[], '@cuisineavec_parvaflos', 'https://www.tiktok.com/@cuisineavec_parvaflos/video/7323670109527100704', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'colombo-poulet');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'kg', null, 0
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Cuisses de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Massalé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Poudre de colombo'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 4
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', 'doux', 5
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Piment végétarien'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', 'ou courgettes', 7
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Aubergine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 8
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'pour servir', 9
from public.recettes r, public.ingredients i where r.slug = 'colombo-poulet' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('gyros-poulet-four', 'Gyros de poulet au four', 'Du poulet mariné au yaourt et à l''origan, cuit serré dans un moule puis tranché finement, à glisser dans une pita.', 'grecque', 'facile', 20, 75, 6, 1.9, array['halal', 'prise_de_masse']::text[], array['La veille, mélange le yaourt, l''huile, le vinaigre, le jus de citron vert, l''origan, le sel, le paprika, du poivre et l''ail écrasé.', 'Coupe le poulet en fines tranches dans la longueur, mélange-le avec la sauce dans un sac et laisse une nuit au frigo.', 'Le lendemain, tasse le poulet dans un moule à cake recouvert de papier cuisson.', 'Fais cuire 1 h 15 à 180 °C.', 'Démoule, saupoudre de paprika et d''origan et tranche finement au couteau.', 'Réchauffe les pitas à la poêle et garnis-les de crudités, de poulet et de sauce blanche.']::text[], '@nosugarhealthy, inspirée de @hungry.happens', 'https://www.tiktok.com/@nosugarhealthy/video/7229387884472716571', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'gyros-poulet-four');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'kg', null, 0
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Vinaigre de cidre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Origan séché'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 7
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'pièce', null, 8
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Pain pita'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', 'salade, tomate, oignon', 9
from public.recettes r, public.ingredients i where r.slug = 'gyros-poulet-four' and i.nom = 'Crudités'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('harira', 'Harira', 'La soupe marocaine du Ramadan, à l''agneau, aux lentilles, aux pois chiches et aux herbes fraîches.', 'marocaine', 'moyen', 25, 120, 6, 1.9, array['halal', 'sans_lactose', 'prise_de_masse']::text[], array['Fais dorer l''agneau en cubes dans l''huile, puis ajoute l''oignon émincé jusqu''à ce qu''il soit translucide, et le céleri haché.', 'Ajoute le concentré de tomate et laisse revenir quelques minutes, puis la moitié des herbes hachées et les tomates mixées.', 'Ajoute les lentilles rincées, les épices, du sel, du poivre et les pois chiches, puis couvre de 2 litres d''eau chaude.', 'Laisse mijoter à feu doux 1 h 30 à 2 h, jusqu''à ce que la viande soit tendre.', 'Délaye la farine dans de l''eau froide et verse-la en remuant pour épaissir. Ajoute les vermicelles et laisse cuire 10 minutes.', 'Ajoute le reste des herbes et sers bien chaud avec du citron.']::text[], '@cookwithbash', 'https://www.tiktok.com/@cookwithbash/video/7481720602986876182', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'harira');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'gigot en cubes', 0
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Agneau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Tomates'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'branche', null, 4
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Céleri'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 8
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 9
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'trempés la veille', 10
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Pois chiches secs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 11
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Lentilles vertes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 12
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 13
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Vermicelles'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 14
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'pour servir', 15
from public.recettes r, public.ingredients i where r.slug = 'harira' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('riz-saute-kimchi', 'Riz sauté au kimchi', 'Le kimchi bokkeumbap coréen : riz sauté au kimchi et à la poitrine de porc, avec un œuf au plat.', 'coreenne', 'facile', 10, 15, 2, 2.4, array['sans_lactose', 'prise_de_masse']::text[], array['Coupe le poireau en fines lamelles, le kimchi en petits morceaux et le porc en lardons.', 'Fais sauter le poireau dans l''huile avec l''ail et une cuillère de piment.', 'Quand ça sent bon, verse la sauce soja et laisse-la bouillir une seconde.', 'Ajoute le porc, le kimchi, le sucre, la sauce de poisson et le reste du piment, et fais sauter 10 minutes à feu moyen-vif.', 'Ajoute le riz et un peu de jus de kimchi, et mélange bien à feu doux.', 'Sers avec un œuf au plat et du sésame.']::text[], '@jayskfood', 'https://www.tiktok.com/@jayskfood/video/7402617182254845217', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'riz-saute-kimchi');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Kimchi'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 160, 'g', 'nature', 1
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Poitrine de porc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'morceau', 'de 3 cm', 2
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Poireau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', 'gochugaru, ou piment d''Espelette', 4
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Piment coréen'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Sauce de poisson'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', 'cuit et tiède', 8
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Riz rond'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 10
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 11
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-kimchi' and i.nom = 'Graines de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('tajine-legumes-pruneaux', 'Tajine de légumes aux pruneaux', 'Un tajine végétarien sucré-salé avec plein de légumes, des pruneaux et un mélange d''épices marocaines.', 'marocaine', 'moyen', 25, 60, 6, 1.5, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Mélange l''ail râpé, toutes les épices, le sel, le poivre, les herbes hachées et l''huile.', 'Fais revenir les oignons émincés dans le tajine ou une cocotte avec le beurre et ce mélange.', 'Dispose les légumes coupés en gros morceaux par-dessus : pommes de terre et carottes au fond, puis fenouil, poivron, courgette et tomates.', 'Ajoute un verre d''eau, couvre et laisse cuire doucement environ 45 minutes.', 'Ajoute les petits pois et les pruneaux et poursuis la cuisson 15 minutes. Sers avec du pain, du couscous ou du riz.']::text[], '@auxdelicesdupalais', 'https://www.tiktok.com/@auxdelicesdupalais/video/7479807128421567766', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'tajine-legumes-pruneaux');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Tomates'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Petits pois surgelés'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Fenouil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 7
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Poivron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 8
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Pruneaux'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'gousse', null, 9
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 10
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 11
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 12
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 13
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Ras el hanout'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', 'facultatif', 14
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Safran'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 15
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Cannelle en bâton'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 16
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 17
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'c. à soupe', null, 18
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 19
from public.recettes r, public.ingredients i where r.slug = 'tajine-legumes-pruneaux' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('mercimek-corbasi', 'Soupe de lentilles corail à la turque', 'La mercimek çorbası, une soupe turque crémeuse aux lentilles corail, prête en 30 minutes.', 'turque', 'facile', 10, 20, 4, 0.8, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais revenir l''oignon haché dans 2 cuillères d''huile, puis le concentré de tomate, l''ail et le cumin.', 'Ajoute les lentilles rincées, la carotte et la pomme de terre en dés.', 'Couvre d''un litre d''eau, ajoute le bouillon cube et du sel, et laisse mijoter 15 minutes.', 'Mixe jusqu''à ce que ce soit bien crémeux.', 'Fais chauffer le reste d''huile avec le paprika et verse-la sur la soupe. Sers avec un bon filet de citron.']::text[], '@cookingwithayeh', 'https://www.tiktok.com/@cookingwithayeh/video/7458681347767422215', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'mercimek-corbasi');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Lentilles corail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'aux légumes', 7
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Bouillon cube'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'ou piment doux', 9
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 10
from public.recettes r, public.ingredients i where r.slug = 'mercimek-corbasi' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('salade-pates-sauce-verte-yaourt', 'Salade de pâtes, sauce verte au yaourt', 'Une grosse salade de pâtes aux crudités et pois chiches, avec une sauce aux herbes et au yaourt à la place de la mayonnaise.', 'mediterraneenne', 'facile', 15, 10, 6, 1.2, array['vegetarien', 'halal', 'casher']::text[], array['Fais cuire les pâtes, rince-les à l''eau froide et égoutte-les.', 'Coupe les tomates, le concombre, le poivron et l''oignon.', 'Mixe les herbes, l''ail râpé, le yaourt, l''huile, le jus du citron vert, du sel et du poivre jusqu''à obtenir une crème verte.', 'Mélange les pâtes, les légumes, les pois chiches et la sauce. Ça se garde plusieurs jours au frigo.']::text[], '@thecheftomy', 'https://www.tiktok.com/@thecheftomy/video/7386677778181016864', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'salade-pates-sauce-verte-yaourt');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Pâtes courtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Tomates cerises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Concombre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'égouttés', 3
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Poivron rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Oignon rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'poignée', 'aneth, basilic, persil', 6
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Herbes fraîches'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 7
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'ou végétal', 8
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 10
from public.recettes r, public.ingredients i where r.slug = 'salade-pates-sauce-verte-yaourt' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('gratin-romanesco-marrons', 'Gratin de chou romanesco aux marrons', 'Un gratin végétarien d''hiver : chou romanesco et marrons dans une béchamel, gratinés au fromage.', 'francaise', 'facile', 15, 30, 4, 2.3, array['vegetarien', 'halal', 'casher']::text[], array['Préchauffe le four à 200 °C. Détaille le romanesco en bouquets et fais-les cuire 8 minutes à l''eau bouillante salée.', 'Fais fondre le beurre, ajoute la farine, puis le lait petit à petit en fouettant jusqu''à ce que la béchamel épaississe. Sale, poivre et ajoute la muscade.', 'Mets le romanesco et les marrons émiettés dans un plat, nappe de béchamel et parsème de fromage.', 'Fais gratiner 20 minutes au four.']::text[], '@recettesvege', 'https://www.tiktok.com/@recettesvege/video/7176715960366206213', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'gratin-romanesco-marrons');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'gratin-romanesco-marrons' and i.nom = 'Chou romanesco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'sous vide', 1
from public.recettes r, public.ingredients i where r.slug = 'gratin-romanesco-marrons' and i.nom = 'Marrons cuits'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'gratin-romanesco-marrons' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'gratin-romanesco-marrons' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'cl', null, 4
from public.recettes r, public.ingredients i where r.slug = 'gratin-romanesco-marrons' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 5
from public.recettes r, public.ingredients i where r.slug = 'gratin-romanesco-marrons' and i.nom = 'Muscade'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 80, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'gratin-romanesco-marrons' and i.nom = 'Fromage râpé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees)
values ('bowl-falafels-houmous', 'Bowl falafels et houmous', 'Un bol coloré avec des falafels maison cuits sans friture, un houmous crémeux et plein de crudités.', 'moyen_orientale', 'moyen', 30, 20, 4, 1.9, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose', 'leger']::text[], array['La veille, fais tremper les pois chiches secs 24 heures dans l''eau froide.', 'Mixe-les égouttés avec l''oignon, 2 gousses d''ail, la maïzena, le paprika, le curcuma, un peu de cumin, du sel, le persil et un fond d''eau tiède. Laisse reposer 30 minutes au frais.', 'Pour le houmous, mixe les pois chiches en conserve avec une gousse d''ail, le tahiné, le reste de cumin, du sel, le jus du citron et un peu d''eau.', 'Forme des boulettes et fais-les cuire 12 minutes à 200 °C au air fryer, retourne-les et compte 6 minutes de plus (ou 25 minutes au four).', 'Dresse les bols avec la roquette, les crudités, l''avocat, la mangue, les falafels et le houmous.']::text[], '@busra.fitness', 'https://www.tiktok.com/@busra.fitness/video/7469467008044698902', null, null, null, 'plat', null, null, null, null, true)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'bowl-falafels-houmous');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', 'à faire tremper 24 h', 0
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Pois chiches secs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 7
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'égouttés', 8
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Tahiné'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 10
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 11
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Roquette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 12
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Chou rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 13
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Concombre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 14
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Tomates cerises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 15
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Avocat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 16
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', 'facultatif', 17
from public.recettes r, public.ingredients i where r.slug = 'bowl-falafels-houmous' and i.nom = 'Mangue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
