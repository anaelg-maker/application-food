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
  ('Roquette', 'fruits_legumes'),
  ('Dashi', 'epicerie'),
  ('Pain de campagne', 'epicerie'),
  ('Jambon', 'boucherie'),
  ('Comté râpé', 'frais'),
  ('Mozzarella râpée', 'frais'),
  ('Légumes surgelés', 'surgeles'),
  ('Graines de cumin', 'epicerie'),
  ('Piment vert', 'fruits_legumes'),
  ('Chou-fleur', 'fruits_legumes'),
  ('Riz arborio', 'epicerie'),
  ('Emmental râpé', 'frais'),
  ('Petites pâtes', 'epicerie'),
  ('Harissa', 'epicerie'),
  ('Menthe séchée', 'epicerie'),
  ('Spaghetti protéinées', 'epicerie'),
  ('Bouillon de bœuf', 'epicerie'),
  ('Graines de chia', 'epicerie'),
  ('Framboises', 'surgeles'),
  ('Myrtilles', 'surgeles'),
  ('Ananas', 'fruits_legumes'),
  ('Pâte à tartiner', 'epicerie'),
  ('Farine de maïs précuite', 'epicerie'),
  ('Mayonnaise', 'epicerie'),
  ('Pilons de poulet', 'boucherie'),
  ('Olives vertes', 'epicerie'),
  ('Fromage fondu en portions', 'frais'),
  ('Haricots blancs secs', 'epicerie'),
  ('Tofu ferme', 'frais'),
  ('Haricots borlotti en conserve', 'epicerie'),
  ('Sauge', 'fruits_legumes'),
  ('Romarin', 'fruits_legumes'),
  ('Potiron', 'fruits_legumes'),
  ('Gnocchis', 'frais'),
  ('Sauce tomate au basilic', 'epicerie'),
  ('Huile de coco', 'epicerie'),
  ('Saumon fumé', 'frais'),
  ('Noix de coco râpée', 'epicerie'),
  ('Pistaches', 'epicerie'),
  ('Semoule extra fine', 'epicerie'),
  ('Levure chimique', 'epicerie'),
  ('Levure boulangère', 'frais'),
  ('Cottage cheese', 'frais'),
  ('Muffin anglais', 'epicerie'),
  ('Poivrons grillés', 'epicerie'),
  ('Pain au levain', 'epicerie'),
  ('Pépites de chocolat', 'epicerie'),
  ('Édulcorant', 'epicerie'),
  ('Cacao en poudre', 'epicerie'),
  ('Sucre vanillé', 'epicerie'),
  ('Thon au naturel', 'epicerie'),
  ('Wasabi', 'epicerie'),
  ('Feuilles de nori', 'epicerie'),
  ('Graines de tournesol', 'epicerie'),
  ('Poudre d''amande', 'epicerie'),
  ('Dattes', 'epicerie'),
  ('Lait végétal', 'frais'),
  ('Edamame écossés', 'surgeles'),
  ('Sel à l''ail', 'epicerie'),
  ('Levure maltée', 'epicerie'),
  ('Petit-suisse', 'frais'),
  ('Compote de pomme', 'epicerie'),
  ('Noix de pécan', 'epicerie'),
  ('Sucre de coco', 'epicerie'),
  ('Cassonade', 'epicerie'),
  ('Haricots blancs en conserve', 'epicerie'),
  ('Orge concassée', 'epicerie'),
  ('Extrait de vanille', 'epicerie'),
  ('Mascarpone', 'frais'),
  ('Biscuits à la cuillère', 'epicerie'),
  ('Café', 'epicerie'),
  ('Sirop d''agave', 'epicerie'),
  ('Riz gluant', 'epicerie'),
  ('Crème de coco', 'epicerie'),
  ('Pâte feuilletée', 'frais'),
  ('Pommes', 'fruits_legumes'),
  ('Beurre demi-sel', 'frais'),
  ('Lait d''amande', 'epicerie'),
  ('Gousse de vanille', 'epicerie'),
  ('Gélatine en feuilles', 'epicerie'),
  ('Fraises', 'fruits_legumes'),
  ('Crème chantilly en bombe', 'frais'),
  ('Glaçons', 'surgeles'),
  ('Thé vert de Chine', 'epicerie'),
  ('Eau de fleur d''oranger', 'epicerie'),
  ('Thé en sachet', 'epicerie'),
  ('Fleurs d''hibiscus séchées', 'epicerie'),
  ('Jus d''ananas', 'epicerie'),
  ('Cardamome', 'epicerie'),
  ('Clous de girofle', 'epicerie'),
  ('Riz long', 'epicerie'),
  ('Lait concentré sucré', 'epicerie'),
  ('Lait concentré non sucré', 'epicerie'),
  ('Lait de soja', 'epicerie'),
  ('Poulet entier', 'boucherie'),
  ('Thym frais', 'fruits_legumes'),
  ('Filet mignon de porc', 'boucherie'),
  ('Fond de veau', 'epicerie'),
  ('Cuisses de canard confites', 'epicerie'),
  ('Chapelure', 'epicerie'),
  ('Betterave cuite', 'fruits_legumes'),
  ('Cerneaux de noix', 'epicerie'),
  ('Graines de lin moulues', 'epicerie'),
  ('Margarine', 'frais'),
  ('Lentilles en conserve', 'epicerie'),
  ('Baies de genièvre', 'epicerie'),
  ('Dos de cabillaud', 'surgeles'),
  ('Aneth', 'fruits_legumes'),
  ('Filet de saumon', 'frais'),
  ('Betterave crue', 'fruits_legumes'),
  ('Raifort', 'epicerie'),
  ('Baies roses', 'epicerie'),
  ('Gros sel', 'epicerie'),
  ('Bouillon de volaille', 'epicerie'),
  ('Noisettes', 'epicerie'),
  ('Pesto rouge', 'epicerie'),
  ('Crème de soja', 'epicerie'),
  ('Pain de mie', 'epicerie'),
  ('Fromage ail et fines herbes', 'frais'),
  ('Épaule de porc', 'boucherie'),
  ('Sofrito', 'epicerie'),
  ('Sucre glace', 'epicerie'),
  ('Crème de marrons', 'epicerie'),
  ('Poire', 'fruits_legumes'),
  ('Extrait d''amande amère', 'epicerie'),
  ('Orange', 'fruits_legumes'),
  ('Vergeoise', 'epicerie'),
  ('Panettone', 'epicerie'),
  ('Glace à la vanille', 'surgeles'),
  ('Caramel au beurre salé', 'epicerie'),
  ('Amandes concassées', 'epicerie'),
  ('Jus d''orange', 'epicerie'),
  ('Quatre-épices', 'epicerie'),
  ('Pâte à croissants', 'frais')
on conflict (nom) do update set rayon = excluded.rayon;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('poulet-tikka-masala', 'Poulet tikka masala', 'Du poulet mariné au yaourt et aux épices, mijoté dans une sauce tomate onctueuse aux noix de cajou.', 'indienne', 'moyen', 15, 30, 4, 2.1, array['halal', 'sans_gluten', 'casher']::text[], array['Coupe le poulet en morceaux. Mélange le yaourt avec la moitié des épices, du sel, du poivre, le concentré de tomate, l''ail haché et un trait de jus de citron.', 'Enrobe le poulet de cette marinade et laisse-le au frigo une heure.', 'Fais dorer le poulet à feu vif 10 à 15 minutes, puis mets-le de côté.', 'Dans la même poêle, fais fondre le beurre et revenir l''oignon émincé. Ajoute les tomates, le reste des épices, les noix de cajou et un peu de jus de citron, puis laisse cuire 10 minutes.', 'Mixe la sauce avec un verre d''eau pour la rendre lisse.', 'Remets le poulet dans la sauce, verse la crème, réchauffe quelques minutes et parsème de persil.']::text[], '@unesoeur_quicuisine', 'https://www.tiktok.com/@unesoeur_quicuisine/video/7478668704406883606', '/recettes/poulet-tikka-masala.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Yaourt nature","par":"Yaourt végétal nature","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('cheese-naan-poulet', 'Cheese naan au poulet', 'Des petits pains à la poêle fourrés au poulet à la crème et au fromage qui file.', 'indienne', 'facile', 15, 15, 3, 2.4, array['halal']::text[], array['Coupe le poulet en petits dés et assaisonne-le avec le sel, le poivre, le paprika, le curry, l''ail et l''huile.', 'Fais-le cuire à la poêle, puis ajoute la crème et le fromage râpé et mélange.', 'Découpe la pâte à pizza en 6 morceaux. Pose sur chacun une tranche de cheddar, un peu de poulet à la crème et de la mozzarella.', 'Referme chaque morceau en pinçant bien les bords, puis aplatis-le avec la main.', 'Fais cuire les naans à la poêle environ 2 minutes de chaque côté, jusqu''à ce qu''ils soient dorés.']::text[], '@malcomsfood2', 'https://www.tiktok.com/@malcomsfood2/video/7398946171516898592', '/recettes/cheese-naan-poulet.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('butter-chicken-express', 'Butter chicken express', 'Une version rapide du butter chicken, prête en un quart d''heure, avec du fromage blanc pour l''onctuosité.', 'indienne', 'facile', 5, 15, 2, 2.3, array['halal', 'sans_gluten', 'casher']::text[], array['Lance la cuisson du riz. Coupe le poulet en morceaux.', 'Fais fondre le beurre dans une poêle et fais-y revenir l''ail haché.', 'Ajoute le poulet et laisse-le dorer quelques minutes de chaque côté, puis saupoudre toutes les épices et mélange.', 'Verse le coulis de tomate, puis le fromage blanc, et remue jusqu''à obtenir une sauce lisse.', 'Ajoute la coriandre ciselée, le miel et la crème, mélange une dernière fois et sers avec le riz.']::text[], '@totocuistot', 'https://www.tiktok.com/@totocuistot/video/7444613708073930006', '/recettes/butter-chicken-express.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Fromage blanc","par":"Yaourt végétal nature","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pates-poivron-speck-fromage-frais', 'Pâtes poivron, speck et fromage frais', 'Un plat italien à petit prix : speck croustillant, poivron fondant et une sauce crémeuse au fromage frais.', 'italienne', 'facile', 5, 15, 3, 1.7, '{}'::text[], array['Coupe le speck en lanières et fais-le dorer à la poêle jusqu''à ce qu''il soit croustillant, puis réserve-le.', 'Coupe le poivron en petits morceaux et fais-le revenir dans la même poêle.', 'Fais cuire les pâtes, en les égouttant un peu avant la fin, et garde une louche d''eau de cuisson.', 'Termine la cuisson des pâtes dans la poêle avec le poivron et l''eau de cuisson.', 'Coupe le feu, ajoute le fromage frais et mélange pour obtenir une sauce crémeuse. Parsème de speck et sers.']::text[], '@micheleelorenzo', 'https://www.tiktok.com/@micheleelorenzo/video/7442659161827069206', '/recettes/pates-poivron-speck-fromage-frais.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Speck","par":"Dinde fumée en tranches","regimes":["halal"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('orecchiette-cremeuses-legumes', 'Orecchiette crémeuses aux légumes', 'Des petites pâtes en sauce crémeuse et épicée, avec tomates, poivron, champignons et épinards.', 'italienne', 'facile', 15, 25, 4, 2.2, array['vegetarien', 'halal', 'casher']::text[], array['Fais cuire les orecchiette dans l''eau salée et garde un verre d''eau de cuisson.', 'Dans une grande poêle, fais fondre le beurre puis revenir l''ail et l''oignon hachés.', 'Ajoute les tomates cerises coupées en deux, les tomates séchées, le poivron et la courgette en lamelles, puis les champignons émincés.', 'Émiette le bouillon cube, ajoute toutes les épices, du sel et du poivre, et mélange bien.', 'Verse l''eau de cuisson, la crème et la sauce Alfredo, puis le fromage râpé, et laisse épaissir quelques minutes.', 'Ajoute les épinards et laisse-les fondre, puis mélange avec les pâtes et sers.']::text[], '@lifewithzee99', 'https://www.tiktok.com/@lifewithzee99/photo/7395812207163985158', '/recettes/orecchiette-cremeuses-legumes.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pinsa-pesto-mortadelle-mozzarella', 'Pinsa pesto, mortadelle et mozzarella', 'Une pinsa romaine croustillante garnie de pesto, de mozzarella fondante et de fines tranches de mortadelle.', 'italienne', 'facile', 5, 10, 2, 3.2, '{}'::text[], array['Préchauffe le four à 230 °C.', 'Étale le pesto sur la base de pinsa.', 'Fais-la cuire 8 à 10 minutes, jusqu''à ce que les bords soient dorés.', 'À la sortie du four, ajoute la mozzarella déchirée et les tranches de mortadelle, puis sers aussitôt.']::text[], '@kitcheneatt', 'https://www.tiktok.com/@kitcheneatt/video/7382148136074005793', '/recettes/pinsa-pesto-mortadelle-mozzarella.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Mortadelle","par":"Blanc de dinde fumé","regimes":["halal"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pates-pesto-burrata', 'Pâtes pesto et burrata', 'La recette des soirs de flemme : des pâtes nappées de pesto crémeux, avec une burrata entière par-dessus.', 'italienne', 'facile', 2, 12, 2, 2.8, array['vegetarien', 'halal', 'casher']::text[], array['Fais cuire les pâtes et garde un peu d''eau de cuisson.', 'Dans une poêle, fais chauffer le pesto avec un petit peu d''eau de cuisson.', 'Ajoute la crème et mélange pour obtenir une sauce lisse.', 'Mets les pâtes égouttées dans la sauce et remue bien.', 'Sers dans les assiettes, pose une burrata sur chacune, avec un filet d''huile d''olive et du parmesan.']::text[], '@food_lounge_', 'https://www.tiktok.com/@food_lounge_/video/7532806057203174678', '/recettes/pates-pesto-burrata.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pates-cremeuses-pesto-tomates-cerises', 'Pâtes crémeuses au pesto et tomates cerises', 'Une sauce crème et pesto relevée d''une pointe de piment, avec des tomates cerises qui éclatent en bouche.', 'italienne', 'facile', 5, 15, 4, 1.7, array['vegetarien', 'halal', 'casher']::text[], array['Fais cuire les pâtes dans l''eau salée et garde un demi-verre d''eau de cuisson.', 'Pendant ce temps, fais chauffer l''huile dans une poêle et fais revenir les tomates cerises entières avec l''ail haché 5 à 7 minutes, jusqu''à ce que leur peau éclate.', 'Baisse le feu, ajoute le pesto, la crème, le piment, l''ail et l''oignon en poudre et du poivre, puis laisse frémir 3 à 4 minutes.', 'Ajoute les pâtes et un peu d''eau de cuisson pour bien les enrober.', 'Sale si besoin et sers avec le parmesan râpé et le basilic.']::text[], '@sophia.elms', 'https://www.tiktok.com/@sophia.elms/video/7556310559235362079', '/recettes/pates-cremeuses-pesto-tomates-cerises.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('carbonara-lardons-volaille', 'Carbonara aux lardons de volaille', 'La vraie carbonara sans crème, en version sans porc avec des lardons de volaille.', 'italienne', 'facile', 5, 12, 2, 1.5, array['halal', 'casher']::text[], array['Fais cuire les spaghetti al dente.', 'Fais dorer les lardons dans une poêle bien chaude, sans huile. Retire-les et garde leur graisse.', 'Dans un bol, fouette les jaunes avec le parmesan râpé et beaucoup de poivre.', 'Ajoute la graisse des lardons et un peu d''eau de cuisson, et fouette pour obtenir une crème.', 'Verse les spaghetti bien chauds dans le bol, ajoute les lardons et mélange. Goûte et sale seulement si besoin.']::text[], '@ammey.food', 'https://www.tiktok.com/@ammey.food/video/7505808690453368086', '/recettes/carbonara-lardons-volaille.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Parmesan","par":"Levure maltée","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('carbonara-traditionnelle', 'Carbonara traditionnelle', 'La recette romaine : pancetta, jaunes d''œufs, pecorino et parmesan, sans une goutte de crème.', 'italienne', 'moyen', 5, 12, 4, 2, '{}'::text[], array['Fais cuire les linguine dans l''eau peu salée, le fromage et la pancetta salent déjà.', 'Coupe la pancetta en dés et fais-la dorer à la poêle à feu moyen, sans matière grasse.', 'Fouette les jaunes avec le pecorino et le parmesan râpés et le poivre, en ajoutant un peu d''eau de cuisson.', 'Hors du feu, verse les pâtes égouttées dans la poêle avec la pancetta, puis la crème d''œufs, et mélange vite pour que la sauce nappe sans cuire en omelette.', 'Sers aussitôt avec un tour de poivre.']::text[], '@seizemay', 'https://www.tiktok.com/@seizemay/video/7173741628534836486', '/recettes/carbonara-traditionnelle.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Pancetta","par":"Dés de dinde fumée","regimes":["halal"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('dahl-lentilles-corail', 'Dahl de lentilles corail', 'Un plat indien complet et réconfortant, à base de lentilles corail, de tomates et de lait de coco.', 'indienne', 'facile', 10, 25, 3, 1, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Émince l''oignon et rince les lentilles à l''eau froide.', 'Fais revenir l''oignon dans l''huile avec l''ail, les épices et une pincée de sel. Si tu n''as que du curcuma, ça suffit.', 'Ajoute les lentilles, le lait de coco, les tomates, 25 cl d''eau et le bouillon cube émietté.', 'Laisse mijoter 20 minutes en remuant de temps en temps, jusqu''à ce que le dahl soit épais.', 'Sers avec du riz, du pain ou un naan. C''est encore meilleur réchauffé le lendemain.']::text[], '@plansennord', 'https://www.tiktok.com/@plansennord/video/7189301449778564358', '/recettes/dahl-lentilles-corail.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('nouilles-sautees-pak-choi', 'Nouilles sautées au pak choï', 'Un plat chinois express avec un paquet de nouilles, un pak choï et une sauce soja bien parfumée.', 'chinoise', 'facile', 10, 10, 1, 1.8, array['vegetarien', 'sans_lactose', 'casher']::text[], array['Lave le pak choï et coupe-le en tronçons d''un centimètre et demi. Émince le demi-oignon et hache l''ail.', 'Dans un bol, mélange les deux sauces soja, la sauce huître, 4 cuillères à soupe d''eau, l''huile de sésame et du poivre.', 'Fais cuire les nouilles selon le paquet, égoutte-les et passe-les vite sous l''eau froide.', 'Dans une poêle chaude avec l''huile, fais sauter l''ail et l''oignon 20 secondes, puis le pak choï 3 à 4 minutes.', 'Ajoute les nouilles et la sauce, et remue sans arrêt jusqu''à ce que la sauce soit absorbée. Parsème d''oignon nouveau.']::text[], '@lerizjaune', 'https://www.tiktok.com/@lerizjaune/video/7314723481189502241', '/recettes/nouilles-sautees-pak-choi.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Sauce huître","par":"Sauce hoisin","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('one-pot-pasta-tomate-mozza', 'One pot pasta tomate-mozza', 'Tout cuit dans la même poêle : les pâtes absorbent la sauce tomate et deviennent ultra crémeuses avec la mozzarella.', 'italienne', 'facile', 5, 20, 2, 1.6, array['vegetarien', 'halal', 'casher']::text[], array['Émince finement l''oignon et fais-le dorer 5 minutes dans l''huile.', 'Ajoute les tomates cerises, le sel, le poivre, les herbes et l''ail, et laisse cuire 4 minutes.', 'Ajoute le concentré de tomate, la crème et les pâtes crues, puis verse juste assez d''eau pour les couvrir.', 'Laisse cuire une dizaine de minutes en remuant, jusqu''à ce que les pâtes soient cuites et l''eau absorbée.', 'Ajoute une bonne partie de la mozzarella, laisse fondre 2 minutes et mélange. Sers avec le reste de mozzarella, un filet d''huile et du basilic.']::text[], '@papillonmignon', 'https://www.tiktok.com/@papillonmignon/video/7332445135172586785', '/recettes/one-pot-pasta-tomate-mozza.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('tortilla-de-patata', 'Tortilla de patata', 'L''omelette espagnole aux pommes de terre et à l''oignon, parfaite avec une salade.', 'espagnole', 'moyen', 15, 30, 4, 0.9, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Épluche les pommes de terre et coupe-les en lamelles fines, d''environ 2 mm. Émince l''oignon.', 'Fais revenir l''oignon dans une bonne quantité d''huile, ajoute les pommes de terre et laisse-les dorer, puis couvre 5 à 10 minutes pour finir la cuisson.', 'Écrase-les grossièrement avec une cuillère.', 'Bats les œufs avec du sel et du poivre dans un grand saladier et ajoute les pommes de terre.', 'Verse le tout dans la poêle huilée et fais cuire quelques minutes à feu moyen.', 'Quand les bords sont pris, retourne la tortilla à l''aide d''une assiette, laisse cuire encore quelques minutes et sers.']::text[], '@guillauminetherond', 'https://www.tiktok.com/@guillauminetherond/video/7351811759163903265', '/recettes/tortilla-de-patata.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chakchouka-une-poele', 'Chakchouka en une poêle', 'Des œufs cuits dans une sauce tomate et poivron bien épicée, avec du yaourt frais et de la feta par-dessus.', 'maghrebine', 'facile', 10, 35, 2, 1.6, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Fais revenir l''oignon émincé 5 minutes dans l''huile à feu moyen.', 'Quand il colore, ajoute le poivron en lamelles et les épices, puis verse le vin blanc et laisse mijoter 5 à 8 minutes.', 'Ajoute les tomates, un peu d''eau, l''origan, le laurier, le sucre, du sel et du poivre, et laisse mijoter 15 minutes.', 'Creuse deux trous dans la sauce et casse un œuf dans chacun.', 'Laisse cuire à feu doux jusqu''à ce que le blanc soit pris et que le jaune reste coulant.', 'Garnis de yaourt grec, de feta émiettée et de persil, et sers avec du pain grillé.']::text[], '@laurenbouffe', 'https://www.tiktok.com/@laurenbouffe/video/7231950802812767514', '/recettes/chakchouka-une-poele.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Vin blanc","par":"Bouillon de légumes","regimes":["halal","casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('taboule-libanais', 'Taboulé libanais', 'Le vrai taboulé : beaucoup de persil et de menthe, un peu de boulgour, des tomates et du citron.', 'libanaise', 'facile', 25, 0, 4, 1.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Rince le boulgour et laisse-le gonfler 15 minutes dans un peu d''eau froide ou de jus de citron.', 'Lave le persil, retire les tiges et hache les feuilles le plus finement possible. Fais pareil avec la menthe.', 'Cisèle l''oignon et coupe les tomates en tout petits dés.', 'Mets tout dans un saladier avec le boulgour égoutté et le jus du citron.', 'Ajoute l''huile, du sel, du poivre et le sumac, mélange et goûte pour ajuster. Un peu de zeste de citron à la fin, c''est parfait.']::text[], '@cookwithbash', 'https://www.tiktok.com/@cookwithbash/video/7485018723095481622', '/recettes/taboule-libanais.jpg', 'Image d''illustration générée par IA', null, 'plat', 180, 4, 18, 11, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('saumon-teriyaki', 'Saumon teriyaki', 'Des dés de saumon laqués dans une sauce sucrée-salée, servis avec du riz et de l''avocat.', 'japonaise', 'facile', 10, 15, 2, 3.9, array['halal', 'casher', 'sans_lactose', 'leger']::text[], array['Lance la cuisson du riz. Coupe le saumon en cubes.', 'Fais-les revenir 4 à 5 minutes dans une poêle chaude avec l''huile, puis réserve-les.', 'Dans la même poêle, verse la sauce soja, le sucre, le miel, 15 cl d''eau, l''ail et le gingembre râpés, puis la maïzena délayée dans un peu d''eau.', 'Laisse mijoter jusqu''à ce que la sauce devienne sirupeuse.', 'Remets le saumon 2 à 3 minutes pour l''enrober, ajoute le sésame et sers avec le riz, l''avocat et la ciboulette.']::text[], '@unzestepourdeux', 'https://www.tiktok.com/@unzestepourdeux/video/7299136115733204256', '/recettes/saumon-teriyaki.jpg', 'Image d''illustration générée par IA', null, 'plat', 720, 38, 95, 22, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('poke-bowl-poulet-mangue', 'Poke bowl poulet mangue', 'Un bol frais et léger : poulet mariné, riz, mangue, avocat et concombre, avec une petite sauce soja-citron vert.', 'hawaienne', 'facile', 20, 10, 2, 3.2, array['halal', 'sans_lactose', 'leger', 'casher']::text[], array['Coupe le poulet en dés et fais-le mariner au frais avec un peu de sauce soja sucrée, du jus de citron, du sésame et du poivre.', 'Fais cuire le riz.', 'Coupe le concombre, l''oignon rouge, l''avocat et la mangue en petits dés. Concasse les cacahuètes.', 'Fais cuire le poulet à la poêle quelques minutes.', 'Mélange la sauce : une cuillère à café de chaque sauce soja, de jus de citron vert et d''huile de sésame.', 'Dans chaque bol, mets le riz, les crudités, la mangue, l''avocat et le poulet au centre, puis les cacahuètes et la sauce.']::text[], '@chloefitnutrition', 'https://www.tiktok.com/@chloefitnutrition/video/7407523140084960545', '/recettes/poke-bowl-poulet-mangue.jpg', 'Image d''illustration générée par IA', null, 'plat', 520, 30, 50, 20, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('poulet-curry-moutarde-pour-un', 'Poulet curry-moutarde pour 1', 'Un repas solo léger et rapide : poulet mijoté dans une sauce curry, moutarde et fromage frais, sur des pâtes.', 'francaise', 'facile', 5, 15, 1, 2.2, array['halal', 'leger', 'casher']::text[], array['Fais cuire les pâtes, ou prends des pâtes cuites d''avance (elles se gardent 3 à 5 jours au frigo).', 'Coupe le poulet en morceaux et émince l''oignon.', 'Dans une poêle, mets le poulet, l''oignon, l''huile, le curry, le miel et la moutarde, et fais cuire 6 minutes à feu vif en remuant.', 'Ajoute 8 cl d''eau froide et le fromage frais, puis laisse mijoter 7 minutes à feu doux.', 'Verse sur les pâtes. Ajoute les légumes que tu veux à côté.']::text[], '@sossopost', 'https://www.tiktok.com/@sossopost/video/7197827922915265797', '/recettes/poulet-curry-moutarde-pour-un.jpg', 'Image d''illustration générée par IA', null, 'plat', 480, 30, 52, 16, true, '[{"remplace":"Fromage frais","par":"Crème végétale (soja ou avoine)","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('porridge-prise-de-masse', 'Porridge prise de masse', 'Un bol de flocons d''avoine à la banane et à la whey, garni de kiwi, de muesli, de chocolat et de beurre de cacahuète.', 'britannique', 'facile', 5, 5, 1, 2.4, array['vegetarien', 'halal', 'casher', 'prise_de_masse']::text[], array['Dans une casserole, mets les flocons d''avoine, la banane écrasée, la whey et de l''eau.', 'Fais chauffer à feu moyen en remuant, et rajoute de l''eau jusqu''à la texture que tu aimes.', 'Verse dans un bol et ajoute le kiwi en rondelles, le muesli et un carré de chocolat.', 'Fais fondre le beurre de cacahuète avec l''autre carré de chocolat 20 secondes au micro-ondes, verse sur le porridge et finis avec un filet de miel.']::text[], '@lfitboys', 'https://www.tiktok.com/@lfitboys/video/7325523708976565536', '/recettes/porridge-prise-de-masse.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 925, 47, 117, 28, false, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('shaker-prise-de-masse', 'Shaker prise de masse', 'Un shake complet à boire en 5 minutes : avoine, banane, fruits rouges, skyr et beurre de cacahuète.', 'americaine', 'facile', 5, 0, 1, 2.8, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'prise_de_masse']::text[], array['Verse le lait dans le blender.', 'Ajoute les flocons d''avoine, le skyr, la whey et le beurre de cacahuète.', 'Ajoute la banane et les fruits rouges.', 'Mixe jusqu''à ce que ce soit bien lisse, en tenant le couvercle, et bois aussitôt.']::text[], '@bourr_', 'https://www.tiktok.com/@bourr_/video/7617178860664130838', '/recettes/shaker-prise-de-masse.jpg', 'Image d''illustration générée par IA', null, 'boisson', 1100, 66, 102, 40, false, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('riz-poulet-miel-soja', 'Riz poulet miel-soja', 'Un plat de prise de masse simple : poulet aux oignons nouveaux laqué miel, soja et vinaigre, avec du riz.', 'chinoise', 'facile', 10, 15, 1, 2, array['halal', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Lance la cuisson du riz.', 'Coupe le poulet en morceaux, émince les oignons nouveaux et hache l''ail.', 'Fais dorer le poulet dans l''huile, puis ajoute l''ail et le blanc des oignons.', 'Verse le miel, la sauce soja et le vinaigre, et laisse réduire jusqu''à ce que le poulet soit bien laqué.', 'Sers sur le riz avec le vert des oignons. Pour plus ou moins de calories, change la quantité de riz.']::text[], '@stefanechop', 'https://www.tiktok.com/@stefanechop/video/7295848843696983329', '/recettes/riz-poulet-miel-soja.jpg', 'Image d''illustration générée par IA', null, 'plat', 677, 49, 91, 13, false, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('butter-chicken-proteine', 'Butter chicken protéiné', 'Un butter chicken allégé et riche en protéines, parfait pour préparer ses repas de la semaine.', 'indienne', 'moyen', 20, 35, 5, 2, array['halal', 'sans_gluten', 'prise_de_masse', 'casher']::text[], array['Coupe le poulet en cubes et fais-le mariner avec le yaourt, 1 cuillère à soupe de garam masala, 1 cuillère à soupe de paprika, la cayenne, du sel et 3 gousses d''ail hachées.', 'Fais dorer le poulet à la poêle jusqu''à ce qu''il soit cuit, puis réserve-le.', 'Dans la même poêle, fais revenir l''oignon haché 5 minutes dans la moitié du beurre, puis ajoute le reste de l''ail.', 'Ajoute les tomates et les noix de cajou et laisse mijoter 15 minutes, puis le cumin, la coriandre, le reste de paprika et de garam masala.', 'Mixe la sauce avec le reste du beurre et le lait jusqu''à ce qu''elle soit lisse.', 'Remets le poulet dans la sauce, laisse mijoter quelques minutes et sers.']::text[], '@stealth_health_life', 'https://www.tiktok.com/@stealth_health_life/video/7148199831423487274', '/recettes/butter-chicken-proteine.jpg', 'Image d''illustration générée par IA', null, 'plat', 305, 39, 14, 9, false, '[{"remplace":"Yaourt grec","par":"Yaourt végétal nature","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('bibimbap-cuiseur-riz', 'Bibimbap au cuiseur à riz', 'Le bibimbap coréen sans y passer la soirée : riz, légumes et bœuf mariné cuisent ensemble, puis un œuf et une sauce gochujang.', 'coreenne', 'facile', 20, 25, 4, 2.7, array['halal', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Rince le riz et mets-le dans le cuiseur avec l''eau indiquée.', 'Fais mariner le bœuf avec l''ail haché, la sauce soja, une demi-cuillère de sucre, un trait d''huile de sésame et du poivre.', 'Coupe les légumes en fines tranches et dispose-les avec le bœuf sur le riz, sans mélanger.', 'Lance la cuisson normale du riz.', 'Mélange la sauce : gochujang, une cuillère à café d''huile de sésame, de sucre et de vinaigre.', 'Fais cuire les œufs au plat, mélange doucement le riz et sers chaque bol avec un œuf et la sauce.']::text[], '@mamalindacooks', 'https://www.tiktok.com/@mamalindacooks/video/7505554064604745003', '/recettes/bibimbap-cuiseur-riz.jpg', 'Image d''illustration générée par IA', null, 'plat', 620, 28, 90, 16, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('curry-brocoli-pois-chiches', 'Curry brocoli et pois chiches', 'Un curry végétarien au lait de coco prêt en 30 minutes, qui se garde très bien pour le lendemain.', 'indienne', 'facile', 10, 20, 3, 1.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais revenir l''oignon émincé et l''ail dans l''huile.', 'Ajoute les épices et laisse-les griller une minute. Tu peux les remplacer par une cuillère de pâte de curry.', 'Ajoute les fleurettes de brocoli, les pois chiches et le lait de coco.', 'Laisse mijoter 20 minutes à feu doux, jusqu''à ce que le brocoli soit tendre.', 'Rectifie l''assaisonnement et sers avec un filet de citron vert et de la coriandre, avec du riz ou un naan.']::text[], '@thedailysaby', 'https://www.tiktok.com/@thedailysaby/video/7494554933627407638', '/recettes/curry-brocoli-pois-chiches.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('fatteh-libanais', 'Fatteh libanais', 'Un plat libanais tout simple : pois chiches, pain pita croustillant, sauce au tahiné et huile au paprika.', 'libanaise', 'facile', 15, 10, 4, 1.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Préchauffe le four à 200 °C. Coupe les pitas en morceaux, mélange-les avec 2 cuillères d''huile et fais-les griller une dizaine de minutes.', 'Fais chauffer le reste d''huile et verse-la sur le paprika et les pignons. Laisse infuser au moins 10 minutes.', 'Mélange le yaourt avec le tahiné, l''ail râpé, le jus du demi-citron et une pincée de sel.', 'Dans un plat, écrase grossièrement les pois chiches à la fourchette.', 'Recouvre de pain grillé, puis de sauce, et termine avec l''huile au paprika.']::text[], '@thecheftomy', 'https://www.tiktok.com/@thecheftomy/video/7243812785954589979', '/recettes/fatteh-libanais.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('lubya-haricots-rouges', 'Lubya, ragoût afghan de haricots rouges', 'Un ragoût afghan réconfortant de haricots rouges à la tomate, au cumin et à la coriandre.', 'afghane', 'facile', 10, 25, 4, 1, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais revenir l''oignon haché dans l''huile, puis l''ail finement haché.', 'Ajoute le cumin et la coriandre, puis le concentré de tomate, et remue une minute.', 'Ajoute les tomates cerises et les tomates pelées, du sel et du poivre.', 'Ajoute les haricots et verse le bouillon juste à hauteur.', 'Laisse mijoter 15 minutes. Sers avec du pain ou du riz, et un peu de yaourt (végétal pour une version vegan).']::text[], '@afghancooks', 'https://www.tiktok.com/@afghancooks/video/7156720389081632042', '/recettes/lubya-haricots-rouges.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('nuggets-pois-chiches', 'Nuggets de pois chiches', 'Des nuggets végétariens au four avec cinq ingrédients et du pain de la veille pour la chapelure.', 'francaise', 'facile', 10, 15, 2, 0.9, array['vegetarien', 'halal', 'casher', 'sans_lactose']::text[], array['Préchauffe le four à 180 °C.', 'Mixe les pois chiches avec l''œuf, les épices, du sel et la farine.', 'Mixe le pain rassis pour en faire de la chapelure.', 'Forme des petits nuggets et roule-les dans la chapelure.', 'Fais-les cuire 10 à 15 minutes au four en les retournant à mi-cuisson.']::text[], '@umain.fr', 'https://www.tiktok.com/@umain.fr/video/7197109113619238149', '/recettes/nuggets-pois-chiches.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('effiloche-pleurotes', 'Effiloché de pleurotes', 'Des pleurotes marinées et rôties qui imitent la viande effilochée, à glisser dans un wrap ou un sandwich.', 'fusion', 'facile', 10, 20, 3, 2.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Préchauffe le four à 180 °C.', 'Effiloche les pleurotes à la main.', 'Mélange l''huile, la sauce soja, le sirop, 2 cuillères à soupe d''eau et les épices.', 'Enrobe bien les pleurotes de cette marinade et étale-les sur une plaque.', 'Fais cuire environ 20 minutes en remuant au bout de 10 minutes, jusqu''à ce qu''elles soient croustillantes dessus.']::text[], '@vicplusgreen', 'https://www.tiktok.com/@vicplusgreen/video/7330637009008020769', '/recettes/effiloche-pleurotes.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('riz-cantonais', 'Riz cantonais', 'Le classique du restaurant chinois, fait maison en 15 minutes : riz, œufs brouillés, petits pois et dés de jambon.', 'chinoise', 'facile', 10, 15, 2, 1.4, array['sans_gluten', 'sans_lactose']::text[], array['Fais cuire le riz si tu n''as pas de riz de la veille.', 'Dans une poêle bien chaude et huilée, fais cuire les œufs en les brouillant, sans trop les cuire, puis réserve-les.', 'Fais revenir les dés de jambon, puis les petits pois avec l''oignon en petits dés, jusqu''à ce que l''oignon devienne translucide.', 'Ajoute le riz, puis les œufs, et mélange bien pour tout lier.', 'Ajoute un filet d''huile et un trait de vinaigre de riz. Pas besoin de sauce soja dans la recette d''origine.']::text[], '@totocuistot', 'https://www.tiktok.com/@totocuistot/video/7435691447019392288', '/recettes/riz-cantonais.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Dés de jambon","par":"Blanc de poulet","regimes":["halal","casher"]},{"remplace":"Dés de jambon","par":"Tofu ferme","regimes":["vegetarien"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('mercimek-kofte', 'Mercimek köfte', 'Des bouchées turques de lentilles corail et de boulgour, relevées au cumin et aux herbes, à manger froides dans une feuille de salade.', 'turque', 'facile', 20, 20, 4, 0.8, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Fais cuire les lentilles dans deux fois leur volume d''eau environ 15 minutes, jusqu''à ce qu''elles absorbent l''eau.', 'Hors du feu, ajoute le boulgour, mélange, couvre et laisse gonfler 15 minutes.', 'Fais revenir la partie blanche des oignons hachés dans l''huile avec le concentré de tomate.', 'Mélange le tout avec les lentilles, le persil et le vert des oignons hachés, le cumin et du sel.', 'Une fois tiède, forme des petites bouchées allongées en serrant dans ta main. Sers-les dans des feuilles de salade.']::text[], '@macuisineturque', 'https://www.tiktok.com/@macuisineturque/video/7347289664346262817', '/recettes/mercimek-kofte.jpg', 'Image d''illustration générée par IA', null, 'encas', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pad-thai-poulet', 'Pad thaï au poulet', 'Des nouilles de riz sautées au poulet, aux carottes et aux pousses de soja, avec cacahuètes et coriandre.', 'thailandaise', 'facile', 15, 15, 2, 2.4, array['halal', 'sans_lactose', 'casher']::text[], array['Fais tremper ou cuire les nouilles de riz selon le paquet, puis égoutte-les.', 'Coupe le poulet en lanières, la carotte en bâtonnets, émince l''oignon et l''ail.', 'Fais sauter le poulet dans l''huile de sésame avec l''ail et l''oignon, puis ajoute la carotte.', 'Ajoute les nouilles, la sauce soja, le sucre, du sel et du poivre, et fais sauter 2 minutes.', 'Ajoute les pousses de soja et l''oignon nouveau en fin de cuisson.', 'Sers avec les cacahuètes concassées, la coriandre et un peu de sauce piment.']::text[], '@akazado', 'https://www.tiktok.com/@akazado/video/7332187034129321249', '/recettes/pad-thai-poulet.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('tajine-kefta-oeufs', 'Tajine de kefta aux œufs', 'Des boulettes de viande épicées mijotées dans une sauce tomate, avec des œufs cuits directement dedans.', 'marocaine', 'moyen', 20, 25, 4, 2, array['halal', 'sans_gluten', 'sans_lactose', 'casher']::text[], array['Mélange la viande avec un oignon haché, la moitié de l''ail, une cuillère à café de chaque épice, du sel, du poivre, un peu de persil et de coriandre, et un filet d''huile.', 'Forme des boulettes de la taille d''une balle de ping-pong.', 'Dans le tajine ou une sauteuse, fais revenir l''autre oignon haché dans l''huile avec la pulpe des tomates râpées.', 'Ajoute le reste des épices et de l''ail, et une partie des herbes.', 'Pose les boulettes dans la sauce, ajoute de l''eau à hauteur et laisse cuire environ 15 minutes.', 'Casse les œufs entre les boulettes, couvre jusqu''à ce qu''ils soient cuits et parsème de coriandre.']::text[], '@bint.medellin', 'https://www.tiktok.com/@bint.medellin/video/7440559589231234336', '/recettes/tajine-kefta-oeufs.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('one-pot-pasta-courgette-citron', 'One pot pasta courgette, citron et yaourt', 'Des pâtes cuites avec les courgettes dans une seule poêle, et une sauce fraîche au yaourt et au citron.', 'italienne', 'facile', 5, 15, 2, 1.4, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Dans une poêle avec l''huile, fais dorer l''ail émincé et les courgettes en dés avec le zeste du citron.', 'Ajoute les pâtes, le bouillon en poudre et 50 cl d''eau.', 'Couvre et laisse cuire en remuant de temps en temps, jusqu''à ce que les pâtes soient cuites.', 'Ajoute le basilic, le jus du citron et le yaourt, mélange, sale, poivre et sers.']::text[], '@the_greenquest', 'https://www.tiktok.com/@the_greenquest/video/7251649111068249370', '/recettes/one-pot-pasta-courgette-citron.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('rouleaux-printemps-crevettes-mangue', 'Rouleaux de printemps crevettes-mangue', 'Des rouleaux frais aux crudités, crevettes et mangue, avec une sauce cacahuète-soja-citron vert.', 'vietnamienne', 'moyen', 30, 3, 2, 3.4, array['sans_lactose', 'leger']::text[], array['Coupe la carotte, le chou et la mangue en fines lanières. Décortique les crevettes et coupe-les en deux dans l''épaisseur.', 'Plonge les vermicelles 3 minutes dans l''eau bouillante, puis rince-les à l''eau froide.', 'Trempe une galette 10 secondes dans l''eau et pose-la sur un torchon humide.', 'Sur la moitié la plus proche de toi, pose la salade, les crudités, la mangue et les vermicelles. Sur l''autre moitié, pose la menthe et trois demi-crevettes.', 'Roule une fois en serrant bien, rabats les côtés et termine de rouler. Recommence pour les autres.', 'Mélange les ingrédients de la sauce et sers-la avec les rouleaux.']::text[], '@les_recettes_de_margaux', 'https://www.tiktok.com/@les_recettes_de_margaux/video/7475774277694885122', '/recettes/rouleaux-printemps-crevettes-mangue.jpg', 'Image d''illustration générée par IA', null, 'plat', 330, 20, 45, 8, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('mafe-allege', 'Mafé allégé', 'Le mafé sénégalais au poulet, aux patates douces et à l''arachide, en version plus légère et riche en protéines.', 'senegalaise', 'moyen', 15, 40, 4, 2.6, array['halal', 'sans_lactose', 'leger', 'casher']::text[], array['Fais dorer les hauts de cuisse 3 à 4 minutes de chaque côté dans une sauteuse très chaude, puis réserve-les.', 'Mélange le beurre de cacahuète en poudre avec un peu d''eau pour faire une pâte.', 'Fais revenir l''oignon, l''ail et le gingembre hachés, puis verse la pulpe de tomate en grattant le fond.', 'Ajoute le concentré de tomate, la pâte d''arachide, le bouillon émietté et un peu de piment si tu aimes.', 'Ajoute la patate douce en cubes et les épinards, et laisse mijoter jusqu''à ce qu''elle soit à moitié cuite.', 'Remets le poulet, couvre et laisse mijoter jusqu''à ce que tout soit fondant. Sers avec un peu de riz.']::text[], '@swiss_fit.cook', 'https://www.tiktok.com/@swiss_fit.cook/video/7423049150750674208', '/recettes/mafe-allege.jpg', 'Image d''illustration générée par IA', null, 'plat', 565, 46, 42, 23, false, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('salade-pates-grecque-proteinee', 'Salade de pâtes à la grecque protéinée', 'Une salade grecque plus nourrissante avec des pâtes de lentilles corail et des pois chiches, idéale pour la semaine.', 'grecque', 'facile', 15, 10, 2, 2.6, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'leger']::text[], array['Fais cuire les pâtes selon le paquet et laisse-les refroidir.', 'Coupe le concombre, les tomates et l''oignon, dénoyaute les olives, et mets tout dans un saladier.', 'Ajoute la feta en dés, les pois chiches et les pâtes.', 'Mélange la moutarde, le miel, l''huile, le vinaigre, le jus du demi-citron, l''origan, du sel et du poivre.', 'Verse sur la salade et mélange.']::text[], '@saskinax', 'https://www.tiktok.com/@saskinax/video/7234555834569592090', '/recettes/salade-pates-grecque-proteinee.jpg', 'Image d''illustration générée par IA', null, 'plat', 590, 30, 62, 24, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chili-con-carne-leger', 'Chili con carne léger', 'Un chili à la viande maigre, aux haricots rouges et au poivron, environ 230 kcal la portion.', 'texmex', 'facile', 10, 25, 4, 1.8, array['halal', 'sans_gluten', 'sans_lactose', 'leger', 'casher']::text[], array['Coupe l''oignon, le poivron et le piment en dés. Mets des gants pour le piment.', 'Fais revenir les légumes 5 minutes dans une cuillère d''huile à feu moyen.', 'Assaisonne avec sel, poivre, ail, paprika et cayenne.', 'Pousse les légumes sur le côté, ajoute le reste d''huile et fais dorer la viande, puis mélange le tout.', 'Ajoute le concentré de tomate et la passata et laisse mijoter 15 minutes.', 'Ajoute les haricots quelques minutes avant la fin. Sers avec du riz ou des nachos.']::text[], '@adamdonnellyfitness', 'https://www.tiktok.com/@adamdonnellyfitness/video/7426782788386409761', '/recettes/chili-con-carne-leger.jpg', 'Image d''illustration générée par IA', null, 'plat', 230, 30, 12, 7, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('bo-bun-maison', 'Bo bun maison', 'Le bol vietnamien : vermicelles, crudités, herbes fraîches, bœuf sauté à la citronnelle et échalotes frites.', 'vietnamienne', 'moyen', 30, 10, 4, 3.3, array['halal', 'sans_lactose', 'leger', 'casher']::text[], array['Coupe le bœuf en fines lamelles et fais-le mariner avec la citronnelle, l''ail et l''oignon hachés, le sel, le poivre, le curcuma, les sauces poisson et huître et 2 cuillères d''huile.', 'Fais cuire les vermicelles selon le paquet, rince-les et égoutte-les.', 'Coupe la carotte, la salade et le concombre, et cisèle les herbes.', 'Fais frire les échalotes émincées dans le reste d''huile jusqu''à ce qu''elles soient dorées, puis égoutte-les.', 'Fais sauter le bœuf 2 minutes dans l''huile des échalotes.', 'Dans chaque bol, mets les vermicelles, les crudités, les herbes, le bœuf, les échalotes et les cacahuètes. Chacun arrose de sauce nem.']::text[], '@cooking.with.morgane', 'https://www.tiktok.com/@cooking.with.morgane/video/7395597625979931937', '/recettes/bo-bun-maison.jpg', 'Image d''illustration générée par IA', null, 'plat', 650, 34, 85, 18, true, '[{"remplace":"Sauce de poisson","par":"Sauce soja","regimes":["casher"]},{"remplace":"Sauce huître","par":"Sauce hoisin","regimes":["casher"]},{"remplace":"Sauce nem","par":"Sauce aigre-douce","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('burrito-facon-chipotle', 'Burrito façon Chipotle', 'Le burrito généreux à la maison : viande effilochée, riz, haricots, guacamole, pico de gallo et fromage.', 'mexicaine', 'moyen', 30, 45, 4, 3.3, array['halal', 'prise_de_masse', 'casher']::text[], array['Fais revenir la viande dans l''huile avec l''oignon et l''ail, puis ajoute les épices, le sucre, le laurier, le ketchup, le coulis et de l''eau à hauteur.', 'Couvre et laisse cuire à feu doux 40 minutes pour le poulet, 1 h 30 à 2 h pour le bœuf, puis effiloche la viande.', 'Pendant ce temps, fais cuire le riz.', 'Pour le pico de gallo, mélange les tomates, une échalote et le jalapeño en petits dés, avec un filet d''huile, du sel et du jus de citron.', 'Pour le guacamole, écrase les avocats avec le reste du citron vert, l''autre échalote hachée, la coriandre, du sel et du poivre.', 'Garnis chaque tortilla de riz, viande, haricots, salade, fromage, crème et des deux sauces, puis roule-la bien serrée.']::text[], '@hungrymarine', 'https://www.tiktok.com/@hungrymarine/video/7298797420249484576', '/recettes/burrito-facon-chipotle.jpg', 'Image d''illustration générée par IA', null, 'plat', 850, 45, 95, 30, true, '[{"remplace":"Fromage râpé","par":"Fromage végétal râpé","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('colombo-poulet', 'Colombo de poulet', 'Le plat antillais au poulet mariné aux épices colombo, avec aubergines et pommes de terre dans une sauce bien épaisse.', 'antillaise', 'moyen', 20, 50, 4, 2, array['halal', 'sans_gluten', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Fais mariner le poulet avec le jus d''un citron et demi, le massalé, la poudre de colombo, l''ail, les piments, une cuillère de sel et un filet d''huile, idéalement la veille ou au moins 2 heures.', 'Fais chauffer l''huile dans une cocotte et fais revenir le poulet. Tu peux ajouter un oignon.', 'Ajoute un peu d''eau et laisse cuire 20 minutes, en rajoutant de l''eau si ça sèche.', 'Ajoute les aubergines en morceaux quand le poulet est cuit, et laisse cuire 15 minutes.', 'Ajoute les pommes de terre en cubes et laisse cuire encore 15 minutes.', 'Arrose du jus du demi-citron restant et sers avec du riz.']::text[], '@cuisineavec_parvaflos', 'https://www.tiktok.com/@cuisineavec_parvaflos/video/7323670109527100704', '/recettes/colombo-poulet.jpg', 'Image d''illustration générée par IA', null, 'plat', 600, 45, 60, 18, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('gyros-poulet-four', 'Gyros de poulet au four', 'Du poulet mariné au yaourt et à l''origan, cuit serré dans un moule puis tranché finement, à glisser dans une pita.', 'grecque', 'facile', 20, 75, 6, 1.9, array['halal', 'prise_de_masse', 'casher']::text[], array['La veille, mélange le yaourt, l''huile, le vinaigre, le jus de citron vert, l''origan, le sel, le paprika, du poivre et l''ail écrasé.', 'Coupe le poulet en fines tranches dans la longueur, mélange-le avec la sauce dans un sac et laisse une nuit au frigo.', 'Le lendemain, tasse le poulet dans un moule à cake recouvert de papier cuisson.', 'Fais cuire 1 h 15 à 180 °C.', 'Démoule, saupoudre de paprika et d''origan et tranche finement au couteau.', 'Réchauffe les pitas à la poêle et garnis-les de crudités, de poulet et de sauce blanche.']::text[], '@nosugarhealthy, inspirée de @hungry.happens', 'https://www.tiktok.com/@nosugarhealthy/video/7229387884472716571', '/recettes/gyros-poulet-four.jpg', 'Image d''illustration générée par IA', null, 'plat', 330, 38, 22, 9, true, '[{"remplace":"Yaourt grec","par":"Yaourt végétal nature","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('harira', 'Harira', 'La soupe marocaine du Ramadan, à l''agneau, aux lentilles, aux pois chiches et aux herbes fraîches.', 'marocaine', 'moyen', 25, 120, 6, 1.9, array['halal', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Fais dorer l''agneau en cubes dans l''huile, puis ajoute l''oignon émincé jusqu''à ce qu''il soit translucide, et le céleri haché.', 'Ajoute le concentré de tomate et laisse revenir quelques minutes, puis la moitié des herbes hachées et les tomates mixées.', 'Ajoute les lentilles rincées, les épices, du sel, du poivre et les pois chiches, puis couvre de 2 litres d''eau chaude.', 'Laisse mijoter à feu doux 1 h 30 à 2 h, jusqu''à ce que la viande soit tendre.', 'Délaye la farine dans de l''eau froide et verse-la en remuant pour épaissir. Ajoute les vermicelles et laisse cuire 10 minutes.', 'Ajoute le reste des herbes et sers bien chaud avec du citron.']::text[], '@cookwithbash', 'https://www.tiktok.com/@cookwithbash/video/7481720602986876182', '/recettes/harira.jpg', 'Image d''illustration générée par IA', null, 'plat', 380, 28, 38, 12, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('riz-saute-kimchi', 'Riz sauté au kimchi', 'Le kimchi bokkeumbap coréen : riz sauté au kimchi et à la poitrine de porc, avec un œuf au plat.', 'coreenne', 'facile', 10, 15, 2, 2.4, array['sans_lactose', 'prise_de_masse']::text[], array['Coupe le poireau en fines lamelles, le kimchi en petits morceaux et le porc en lardons.', 'Fais sauter le poireau dans l''huile avec l''ail et une cuillère de piment.', 'Quand ça sent bon, verse la sauce soja et laisse-la bouillir une seconde.', 'Ajoute le porc, le kimchi, le sucre, la sauce de poisson et le reste du piment, et fais sauter 10 minutes à feu moyen-vif.', 'Ajoute le riz et un peu de jus de kimchi, et mélange bien à feu doux.', 'Sers avec un œuf au plat et du sésame.']::text[], '@jayskfood', 'https://www.tiktok.com/@jayskfood/video/7402617182254845217', '/recettes/riz-saute-kimchi.jpg', 'Image d''illustration générée par IA', null, 'plat', 640, 22, 75, 27, true, '[{"remplace":"Poitrine de porc","par":"Hauts de cuisse de poulet","regimes":["halal"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('tajine-legumes-pruneaux', 'Tajine de légumes aux pruneaux', 'Un tajine végétarien sucré-salé avec plein de légumes, des pruneaux et un mélange d''épices marocaines.', 'marocaine', 'moyen', 25, 60, 6, 1.5, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Mélange l''ail râpé, toutes les épices, le sel, le poivre, les herbes hachées et l''huile.', 'Fais revenir les oignons émincés dans le tajine ou une cocotte avec le beurre et ce mélange.', 'Dispose les légumes coupés en gros morceaux par-dessus : pommes de terre et carottes au fond, puis fenouil, poivron, courgette et tomates.', 'Ajoute un verre d''eau, couvre et laisse cuire doucement environ 45 minutes.', 'Ajoute les petits pois et les pruneaux et poursuis la cuisson 15 minutes. Sers avec du pain, du couscous ou du riz.']::text[], '@auxdelicesdupalais', 'https://www.tiktok.com/@auxdelicesdupalais/video/7479807128421567766', '/recettes/tajine-legumes-pruneaux.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('mercimek-corbasi', 'Soupe de lentilles corail à la turque', 'La mercimek çorbası, une soupe turque crémeuse aux lentilles corail, prête en 30 minutes.', 'turque', 'facile', 10, 20, 4, 0.8, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais revenir l''oignon haché dans 2 cuillères d''huile, puis le concentré de tomate, l''ail et le cumin.', 'Ajoute les lentilles rincées, la carotte et la pomme de terre en dés.', 'Couvre d''un litre d''eau, ajoute le bouillon cube et du sel, et laisse mijoter 15 minutes.', 'Mixe jusqu''à ce que ce soit bien crémeux.', 'Fais chauffer le reste d''huile avec le paprika et verse-la sur la soupe. Sers avec un bon filet de citron.']::text[], '@cookingwithayeh', 'https://www.tiktok.com/@cookingwithayeh/video/7458681347767422215', '/recettes/mercimek-corbasi.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('salade-pates-sauce-verte-yaourt', 'Salade de pâtes, sauce verte au yaourt', 'Une grosse salade de pâtes aux crudités et pois chiches, avec une sauce aux herbes et au yaourt à la place de la mayonnaise.', 'mediterraneenne', 'facile', 15, 10, 6, 1.2, array['vegetarien', 'halal', 'casher']::text[], array['Fais cuire les pâtes, rince-les à l''eau froide et égoutte-les.', 'Coupe les tomates, le concombre, le poivron et l''oignon.', 'Mixe les herbes, l''ail râpé, le yaourt, l''huile, le jus du citron vert, du sel et du poivre jusqu''à obtenir une crème verte.', 'Mélange les pâtes, les légumes, les pois chiches et la sauce. Ça se garde plusieurs jours au frigo.']::text[], '@thecheftomy', 'https://www.tiktok.com/@thecheftomy/video/7386677778181016864', '/recettes/salade-pates-sauce-verte-yaourt.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('gratin-romanesco-marrons', 'Gratin de chou romanesco aux marrons', 'Un gratin végétarien d''hiver : chou romanesco et marrons dans une béchamel, gratinés au fromage.', 'francaise', 'facile', 15, 30, 4, 2.3, array['vegetarien', 'halal', 'casher']::text[], array['Préchauffe le four à 200 °C. Détaille le romanesco en bouquets et fais-les cuire 8 minutes à l''eau bouillante salée.', 'Fais fondre le beurre, ajoute la farine, puis le lait petit à petit en fouettant jusqu''à ce que la béchamel épaississe. Sale, poivre et ajoute la muscade.', 'Mets le romanesco et les marrons émiettés dans un plat, nappe de béchamel et parsème de fromage.', 'Fais gratiner 20 minutes au four.']::text[], '@recettesvege', 'https://www.tiktok.com/@recettesvege/video/7176715960366206213', '/recettes/gratin-romanesco-marrons.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('bowl-falafels-houmous', 'Bowl falafels et houmous', 'Un bol coloré avec des falafels maison cuits sans friture, un houmous crémeux et plein de crudités.', 'moyen_orientale', 'moyen', 30, 20, 4, 1.9, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose', 'leger']::text[], array['La veille, fais tremper les pois chiches secs 24 heures dans l''eau froide.', 'Mixe-les égouttés avec l''oignon, 2 gousses d''ail, la maïzena, le paprika, le curcuma, un peu de cumin, du sel, le persil et un fond d''eau tiède. Laisse reposer 30 minutes au frais.', 'Pour le houmous, mixe les pois chiches en conserve avec une gousse d''ail, le tahiné, le reste de cumin, du sel, le jus du citron et un peu d''eau.', 'Forme des boulettes et fais-les cuire 12 minutes à 200 °C au air fryer, retourne-les et compte 6 minutes de plus (ou 25 minutes au four).', 'Dresse les bols avec la roquette, les crudités, l''avocat, la mangue, les falafels et le houmous.']::text[], '@busra.fitness', 'https://www.tiktok.com/@busra.fitness/video/7469467008044698902', '/recettes/bowl-falafels-houmous.jpg', 'Image d''illustration générée par IA', null, 'plat', 560, 20, 60, 26, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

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

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('oyakodon', 'Oyakodon', 'Le bol japonais réconfortant : poulet et oignon mijotés dans un bouillon soja, avec une omelette baveuse sur du riz.', 'japonaise', 'facile', 10, 15, 2, 2.2, array['halal', 'sans_lactose', 'casher']::text[], array['Lance la cuisson du riz.', 'Coupe le poulet en morceaux et l''oignon en grosses lamelles.', 'Dans une petite poêle, verse 30 cl d''eau, la sauce soja, 10 cl de bouillon et le dashi, puis ajoute le poulet et l''oignon.', 'Laisse mijoter une dizaine de minutes, jusqu''à ce que le poulet soit cuit.', 'Bats légèrement les œufs, verse-les sur le poulet et couvre une minute : ils doivent rester baveux.', 'Fais glisser le tout sur le riz et parsème de ciboulette.']::text[], '@happycook.fr', 'https://www.tiktok.com/@happycook.fr/video/7240399658269363483', '/recettes/oyakodon.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Dashi","par":"Bouillon de légumes","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'oyakodon');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'désossée, ou un blanc', 0
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Cuisses de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', 'claire', 2
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', 'de volaille', 3
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Bouillon cube'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'cl', 'facultatif', 4
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Dashi'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 6
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Ciboulette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Riz rond'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('gratin-pates-courgettes-feta', 'Gratin de pâtes courgettes-feta express', 'Tout cru dans un seul plat, direction le four : les pâtes cuisent dans la crème et deviennent croustillantes sur le dessus.', 'francaise', 'facile', 10, 40, 2, 2, array['vegetarien', 'halal', 'casher']::text[], array['Préchauffe le four à 180 °C chaleur tournante et huile un grand plat.', 'Coupe les courgettes en dés, émince l''oignon, coupe les olives et les tomates séchées, cisèle la menthe.', 'Mets tout dans le plat avec les pâtes crues, le paprika, le sel, le poivre, la crème et le bouillon.', 'Mélange, lisse le dessus et émiette la feta.', 'Fais cuire 40 minutes, jusqu''à ce que le dessus soit bien doré. Sers avec une salade verte.']::text[], '@mesbrouillonsdecuisine', 'https://www.tiktok.com/@mesbrouillonsdecuisine/video/7239594270825467163', '/recettes/gratin-pates-courgettes-feta.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'gratin-pates-courgettes-feta');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 180, 'g', 'au blé classique', 0
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Pâtes courtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Oignon rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 8, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Olives noires'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Tomates séchées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'feuille', null, 5
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Paprika fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'cl', 'ou crème de soja', 7
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 37.5, 'cl', 'ou de l''eau', 8
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Bouillon de légumes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 75, 'g', null, 9
from public.recettes r, public.ingredients i where r.slug = 'gratin-pates-courgettes-feta' and i.nom = 'Feta'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('croque-monsieur-maison', 'Croque-monsieur maison', 'Le croque gourmand au four : pain de campagne, jambon, béchamel au comté et mozzarella gratinée.', 'francaise', 'facile', 15, 10, 2, 2.3, '{}'::text[], array['Fais fondre le beurre, ajoute la farine puis le lait en fouettant, jusqu''à ce que la béchamel épaississe. Sale, ajoute la muscade et une poignée de comté.', 'Fais griller rapidement les tranches de pain.', 'Sur une tranche, étale de la béchamel, du comté, 2 tranches de jambon, encore du comté, puis referme.', 'Nappe le dessus de béchamel, de mozzarella et de comté.', 'Passe au four quelques minutes puis sous le gril jusqu''à ce que ce soit bien doré.']::text[], '@krakfood', 'https://www.tiktok.com/@krakfood/video/7338851849845476640', '/recettes/croque-monsieur-maison.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Jambon","par":"Blanc de dinde en tranches","regimes":["halal"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'croque-monsieur-maison');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'croque-monsieur-maison' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'croque-monsieur-maison' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'cl', 'entier', 2
from public.recettes r, public.ingredients i where r.slug = 'croque-monsieur-maison' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 3
from public.recettes r, public.ingredients i where r.slug = 'croque-monsieur-maison' and i.nom = 'Muscade'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'tranche', null, 4
from public.recettes r, public.ingredients i where r.slug = 'croque-monsieur-maison' and i.nom = 'Pain de campagne'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'tranche', null, 5
from public.recettes r, public.ingredients i where r.slug = 'croque-monsieur-maison' and i.nom = 'Jambon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 80, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'croque-monsieur-maison' and i.nom = 'Comté râpé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'croque-monsieur-maison' and i.nom = 'Mozzarella râpée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('nasi-goreng-poulet', 'Nasi goreng au poulet', 'Le riz sauté indonésien au poulet et à la sauce soja sucrée, servi avec un œuf au plat.', 'indonesienne', 'facile', 10, 15, 2, 2, array['halal', 'sans_lactose', 'casher']::text[], array['Dans un wok très chaud avec l''huile, fais revenir l''oignon 1 à 2 minutes, puis le poulet en petits morceaux.', 'Ajoute les deux sauces soja et fais cuire jusqu''à ce que le poulet soit presque cuit.', 'Ajoute les légumes surgelés et l''ail haché, et laisse une minute.', 'Pousse tout sur le côté, brouille un œuf dans le wok, puis mélange.', 'Ajoute le riz et remue bien.', 'Fais cuire un œuf au plat par personne et sers dessus, avec la tomate et le concombre.']::text[], '@jasminseats', 'https://www.tiktok.com/@jasminseats/video/7339820441046961426', '/recettes/nasi-goreng-poulet.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'nasi-goreng-poulet');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 0
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Sauce soja noire'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'kecap manis', 4
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Sauce soja sucrée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 5
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', 'mélange', 6
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Légumes surgelés'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 7
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'cuit la veille si possible', 8
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 9
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Tomates'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 10
from public.recettes r, public.ingredients i where r.slug = 'nasi-goreng-poulet' and i.nom = 'Concombre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('aloo-gobi', 'Aloo gobi', 'Un curry indien sec et économique de pommes de terre et de chou-fleur aux épices.', 'indienne', 'facile', 10, 25, 3, 1.2, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais chauffer l''huile avec les graines de cumin une minute.', 'Ajoute l''oignon en dés, l''ail et le piment hachés, et fais revenir 2 minutes.', 'Ajoute le sel et toutes les épices, et remue une minute.', 'Ajoute les pommes de terre en cubes et un verre d''eau, et laisse cuire 5 minutes.', 'Ajoute le chou-fleur en bouquets et les tomates en dés, et laisse cuire jusqu''à ce que les pommes de terre soient tendres, en remuant peu. Rajoute un peu d''eau si ça sèche.', 'Parsème de coriandre, arrose de citron et sers avec du riz ou du pain.']::text[], '@dr.vegan', 'https://www.tiktok.com/@dr.vegan/video/7193423235126529286', '/recettes/aloo-gobi.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'aloo-gobi');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 0
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 1
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Graines de cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Piment vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Coriandre moulue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Garam masala'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 9
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 10
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Chou-fleur'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 11
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Tomates'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 12
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 13
from public.recettes r, public.ingredients i where r.slug = 'aloo-gobi' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('risotto-champignons-fromage', 'Risotto champignons et fromage', 'Un risotto simple et pas cher aux champignons, à l''emmental et à la crème.', 'italienne', 'moyen', 10, 25, 4, 1.4, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Fais chauffer le bouillon dans une casserole.', 'Émince les champignons et l''ail, et fais-les revenir dans l''huile.', 'Ajoute le riz et remue jusqu''à ce qu''il devienne translucide.', 'Verse le bouillon louche par louche, en remuant et en attendant qu''il soit absorbé avant d''en remettre, environ 18 minutes. Ajoute le curcuma en cours de route.', 'Hors du feu, ajoute l''emmental et la crème, mélange et sers.']::text[], '@gastronogeekofficiel', 'https://www.tiktok.com/@gastronogeekofficiel/video/7389295848716291361', '/recettes/risotto-champignons-fromage.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'risotto-champignons-fromage');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'risotto-champignons-fromage' and i.nom = 'Riz arborio'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'bruns', 1
from public.recettes r, public.ingredients i where r.slug = 'risotto-champignons-fromage' and i.nom = 'Champignons de Paris'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', 'grosse', 2
from public.recettes r, public.ingredients i where r.slug = 'risotto-champignons-fromage' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'l', 'ou de l''eau', 3
from public.recettes r, public.ingredients i where r.slug = 'risotto-champignons-fromage' and i.nom = 'Bouillon de légumes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', 'ou du safran', 4
from public.recettes r, public.ingredients i where r.slug = 'risotto-champignons-fromage' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 80, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'risotto-champignons-fromage' and i.nom = 'Emmental râpé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'risotto-champignons-fromage' and i.nom = 'Crème fraîche épaisse'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'risotto-champignons-fromage' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('muffins-sales-carotte-courgette', 'Muffins salés carotte-courgette', 'Six petits muffins légers avec seulement quatre ingrédients, parfaits pour finir des légumes.', 'francaise', 'facile', 10, 40, 6, 0.4, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'leger']::text[], array['Préchauffe le four à 180 °C.', 'Râpe la carotte et la courgette.', 'Mélange-les avec le parmesan, les œufs, le persil, du sel et du poivre.', 'Répartis dans 6 moules à muffins.', 'Fais cuire 40 minutes, laisse tiédir et démoule.']::text[], '@vilmawellness', 'https://www.tiktok.com/@vilmawellness/video/7371116586805038369', '/recettes/muffins-sales-carotte-courgette.jpg', 'Image d''illustration générée par IA', null, 'encas', 35, 3, 1, 2, false, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'muffins-sales-carotte-courgette');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'muffins-sales-carotte-courgette' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'muffins-sales-carotte-courgette' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'muffins-sales-carotte-courgette' and i.nom = 'Parmesan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'muffins-sales-carotte-courgette' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 4
from public.recettes r, public.ingredients i where r.slug = 'muffins-sales-carotte-courgette' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chou-fleur-roti-epices', 'Chou-fleur rôti aux épices', 'Du chou-fleur rôti au four avec sauce soja, curcuma et curry, qui donne envie d''en manger plus souvent.', 'indienne', 'facile', 10, 20, 2, 1, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Préchauffe le four à 200 °C.', 'Détaille le chou-fleur en petits bouquets.', 'Mélange-les avec l''huile, la sauce soja, les épices, du sel et du poivre.', 'Étale sur une plaque recouverte de papier cuisson, sans entasser.', 'Fais rôtir 20 minutes et sers avec du riz basmati.']::text[], '@juliethoumire', 'https://www.tiktok.com/@juliethoumire/video/7185258813522464005', '/recettes/chou-fleur-roti-epices.jpg', 'Image d''illustration générée par IA', null, 'plat', 240, 6, 34, 9, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chou-fleur-roti-epices');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'chou-fleur-roti-epices' and i.nom = 'Chou-fleur'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chou-fleur-roti-epices' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'chou-fleur-roti-epices' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chou-fleur-roti-epices' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chou-fleur-roti-epices' and i.nom = 'Curry en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 5
from public.recettes r, public.ingredients i where r.slug = 'chou-fleur-roti-epices' and i.nom = 'Piment en flocons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'chou-fleur-roti-epices' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 120, 'g', 'pour servir, facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'chou-fleur-roti-epices' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chorba-mfawra', 'Chorba mfawra', 'Une chorba tunisienne légère cuite à la vapeur, avec légumes, petites pâtes, harissa et menthe.', 'tunisienne', 'facile', 15, 30, 4, 0.9, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Hache l''oignon et le persil, coupe les carottes en petits dés et les épinards en lanières.', 'Dans un saladier, mélange les légumes, les petits pois et les pâtes crues avec le concentré, la harissa, les épices, du sel et l''huile.', 'Mets le tout dans le panier d''un couscoussier ou d''un cuit-vapeur et fais cuire à la vapeur 30 minutes, en remuant à mi-cuisson.', 'Sers chaud, avec un filet d''huile et un peu de citron si tu aimes.']::text[], '@nada_s_diary', 'https://www.tiktok.com/@nada_s_diary/video/7441598175271537953', '/recettes/chorba-mfawra.jpg', 'Image d''illustration générée par IA', null, 'plat', 230, 7, 38, 6, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chorba-mfawra');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 2
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'ou blettes, facultatif', 3
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Épinards'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Petits pois surgelés'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 120, 'g', 'plombs ou langues d''oiseau', 5
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Petites pâtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Harissa'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 9
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Menthe séchée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 10
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Paprika fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 11
from public.recettes r, public.ingredients i where r.slug = 'chorba-mfawra' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('risotto-express-champignons-epinards', 'Risotto express champignons-épinards', 'Un faux risotto rapide au riz basmati, aux champignons et aux épinards, rendu crémeux avec un peu de fromage frais.', 'italienne', 'facile', 10, 20, 2, 1.5, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'leger']::text[], array['Prépare le bouillon avec le cube et un litre d''eau chaude.', 'Fais revenir l''oignon et l''ail hachés dans l''huile, puis les champignons émincés.', 'Quand ils ont réduit, ajoute les épinards petit à petit en remuant.', 'Ajoute le riz, sale, poivre, puis verse le bouillon louche par louche en couvrant entre chaque ajout, jusqu''à ce que le riz soit fondant.', 'Ajoute le fromage frais pour la crème et sers.']::text[], '@vivredeaufraiche', 'https://www.tiktok.com/@vivredeaufraiche/video/7271932102445141280', '/recettes/risotto-express-champignons-epinards.jpg', 'Image d''illustration générée par IA', null, 'plat', 380, 11, 66, 7, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'risotto-express-champignons-epinards');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 140, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'risotto-express-champignons-epinards' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'risotto-express-champignons-epinards' and i.nom = 'Champignons de Paris'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'risotto-express-champignons-epinards' and i.nom = 'Épinards'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'risotto-express-champignons-epinards' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 4
from public.recettes r, public.ingredients i where r.slug = 'risotto-express-champignons-epinards' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'de légumes ou de volaille', 5
from public.recettes r, public.ingredients i where r.slug = 'risotto-express-champignons-epinards' and i.nom = 'Bouillon cube'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', 'type Saint Môret', 6
from public.recettes r, public.ingredients i where r.slug = 'risotto-express-champignons-epinards' and i.nom = 'Fromage frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'risotto-express-champignons-epinards' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('bolognaise-proteinee-legere', 'Bolognaise protéinée légère', 'Une bolognaise au bœuf maigre et au yaourt grec, sur des spaghetti protéinées : 455 kcal la portion.', 'italienne', 'facile', 10, 30, 4, 2.4, array['halal', 'leger', 'casher']::text[], array['Fais dorer l''oignon finement haché dans une poêle chaude.', 'Ajoute la viande, assaisonne et fais-la dorer, puis réserve-la.', 'Dans la même poêle, mets l''ail, le concentré, les tomates, le bouillon et les herbes, et laisse mijoter 10 minutes.', 'Remets la viande et laisse épaissir pendant que les pâtes cuisent.', 'Hors du feu, ajoute le yaourt grec pour rendre la sauce crémeuse.', 'Mélange avec les pâtes et sers avec le parmesan et le persil.']::text[], '@hunt4shredz', 'https://www.tiktok.com/@hunt4shredz/video/7623469835804003597', '/recettes/bolognaise-proteinee-legere.jpg', 'Image d''illustration générée par IA', null, 'plat', 455, 39, 45, 12, false, '[{"remplace":"Yaourt grec","par":"Yaourt végétal nature","regimes":["casher"]},{"remplace":"Parmesan","par":"Levure maltée","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'bolognaise-proteinee-legere');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 225, 'g', 'ou classiques', 0
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Spaghetti protéinées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 450, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Bœuf haché 5 %'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 12, 'cl', null, 6
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Bouillon de bœuf'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Herbes italiennes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 225, 'g', '0 %', 8
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', 'facultatif', 9
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Parmesan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'facultatif', 10
from public.recettes r, public.ingredients i where r.slug = 'bolognaise-proteinee-legere' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('overnight-oats-proteines', 'Overnight oats protéinés', 'Des flocons d''avoine qui gonflent toute la nuit avec chia, yaourt grec et lait, garnis de fruits rouges et d''ananas.', 'americaine', 'facile', 5, 0, 1, 1.6, array['vegetarien', 'halal', 'casher', 'leger']::text[], array['Dans un bocal, mélange les flocons d''avoine, les graines de chia, la whey, le yaourt et le lait.', 'Ferme et laisse une nuit au frigo.', 'Le matin, garnis de framboises, de myrtilles (tu peux les faire compoter un peu) et d''ananas.']::text[], '@momnutritionist', 'https://www.tiktok.com/@momnutritionist/video/7373000162060340522', '/recettes/overnight-oats-proteines.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 420, 33, 50, 10, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'overnight-oats-proteines');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 45, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-proteines' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-proteines' and i.nom = 'Graines de chia'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', 'facultatif', 2
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-proteines' and i.nom = 'Whey'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', 'ou 160 g sans whey', 3
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-proteines' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 18, 'cl', null, 4
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-proteines' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-proteines' and i.nom = 'Framboises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-proteines' and i.nom = 'Myrtilles'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-proteines' and i.nom = 'Ananas'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('overnight-oats-prise-de-masse', 'Overnight oats prise de masse', 'Un petit-déjeuner gourmand à préparer la veille : avoine, skyr à la whey vanille, chocolat noir et pâte à tartiner, 620 kcal.', 'francaise', 'facile', 5, 1, 1, 2.3, array['vegetarien', 'halal', 'casher', 'prise_de_masse']::text[], array['Mets les flocons d''avoine dans un petit plat et verse le lait pour les imbiber.', 'Mélange le skyr avec la whey et étale-le sur l''avoine.', 'Fais fondre le chocolat 30 secondes au micro-ondes avec une goutte de lait et verse-le dessus.', 'Ajoute la pâte à tartiner et laisse une nuit au frigo.']::text[], '@matthieu_fitjf', 'https://www.tiktok.com/@matthieu_fitjf/video/7469442274888289559', '/recettes/overnight-oats-prise-de-masse.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 620, 47, 54, 23, false, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'overnight-oats-prise-de-masse');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-prise-de-masse' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', null, 1
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-prise-de-masse' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 160, 'g', 'ou fromage blanc', 2
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-prise-de-masse' and i.nom = 'Skyr'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', 'vanille', 3
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-prise-de-masse' and i.nom = 'Whey'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', '85 %', 4
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-prise-de-masse' and i.nom = 'Chocolat noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'overnight-oats-prise-de-masse' and i.nom = 'Pâte à tartiner'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pates-proteinees-cremeuses', 'Pâtes protéinées crémeuses', 'Un meal prep de prise de masse : pâtes, bœuf haché maigre, sauce tomate et skyr pour une sauce crémeuse, 800 kcal.', 'italienne', 'facile', 5, 15, 1, 2.5, array['halal', 'prise_de_masse', 'casher']::text[], array['Fais cuire les pâtes.', 'Dans une poêle avec l''huile, fais cuire la viande en l''émiettant, avec du sel et du poivre.', 'Ajoute le coulis, la crème et le parmesan.', 'Ajoute les pâtes et mélange.', 'Coupe le feu, puis ajoute le skyr et remue jusqu''à obtenir une sauce crémeuse.']::text[], '@matthieu_fitjf', 'https://www.tiktok.com/@matthieu_fitjf/video/7427433485691800864', '/recettes/pates-proteinees-cremeuses.jpg', 'Image d''illustration générée par IA', null, 'plat', 800, 60, 92, 21, false, '[{"remplace":"Skyr","par":"Yaourt végétal nature","regimes":["casher"]},{"remplace":"Parmesan","par":"Levure maltée","regimes":["casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pates-proteinees-cremeuses');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'pates-proteinees-cremeuses' and i.nom = 'Pâtes courtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 130, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pates-proteinees-cremeuses' and i.nom = 'Bœuf haché 5 %'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pates-proteinees-cremeuses' and i.nom = 'Coulis de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'cl', 'légère', 3
from public.recettes r, public.ingredients i where r.slug = 'pates-proteinees-cremeuses' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pates-proteinees-cremeuses' and i.nom = 'Skyr'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pates-proteinees-cremeuses' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'pates-proteinees-cremeuses' and i.nom = 'Parmesan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chicken-adobo', 'Chicken adobo', 'Le plat philippin : cuisses de poulet mijotées dans la sauce soja, le vinaigre, l''ail et le laurier.', 'philippine', 'facile', 10, 30, 2, 2.3, array['halal', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Retire le gras du poulet et fais-le saisir sur toutes les faces.', 'Ajoute l''oignon haché, l''ail et le poivre, et laisse fondre.', 'Verse la sauce soja, le vinaigre, le sucre, le laurier et juste assez d''eau pour couvrir.', 'Couvre et laisse mijoter 15 minutes, puis découvre et laisse réduire environ 10 minutes.', 'Goûte, ajuste et sers avec du riz et de l''oignon nouveau.']::text[], '@feedmi', 'https://www.tiktok.com/@feedmi/video/7250651053752962350', '/recettes/chicken-adobo.jpg', 'Image d''illustration générée par IA', null, 'plat', 640, 50, 70, 16, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chicken-adobo');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 450, 'g', 'désossés, sans peau', 0
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Hauts de cuisse de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.25, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 8, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'concassé', 3
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Poivre noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 12, 'cl', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 12, 'cl', 'ou de canne', 5
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Vinaigre de cidre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Sucre roux'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'feuille', null, 7
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Laurier'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif', 9
from public.recettes r, public.ingredients i where r.slug = 'chicken-adobo' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('arepas-reina-pepiada', 'Arepas reina pepiada', 'Des galettes vénézuéliennes de maïs garnies de poulet effiloché, d''avocat et de citron vert.', 'venezuelienne', 'moyen', 25, 15, 4, 2.4, array['halal', 'sans_gluten', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Pour la garniture, mélange le poulet effiloché, les avocats écrasés, la mayonnaise, le jus des citrons, la coriandre, du sel et du poivre. Réserve au frais.', 'Mélange la farine de maïs avec du sel, puis ajoute petit à petit 30 cl d''eau tiède en pétrissant.', 'Laisse reposer 10 minutes. La pâte doit être humide mais ferme, sans craquer quand tu l''aplatis.', 'Forme 4 galettes épaisses et fais-les cuire à la poêle 5 à 7 minutes de chaque côté.', 'Ouvre-les en deux et garnis-les généreusement.']::text[], '@xavskitchen', 'https://www.tiktok.com/@xavskitchen/video/7647097303844637974', '/recettes/arepas-reina-pepiada.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 560, 28, 40, 32, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'arepas-reina-pepiada');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'type PAN', 0
from public.recettes r, public.ingredients i where r.slug = 'arepas-reina-pepiada' and i.nom = 'Farine de maïs précuite'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'gros, cuit', 1
from public.recettes r, public.ingredients i where r.slug = 'arepas-reina-pepiada' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'arepas-reina-pepiada' and i.nom = 'Avocat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'arepas-reina-pepiada' and i.nom = 'Mayonnaise'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'arepas-reina-pepiada' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 5
from public.recettes r, public.ingredients i where r.slug = 'arepas-reina-pepiada' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chorba-beida', 'Chorba beida', 'La soupe blanche algérienne du Ramadan, à l''agneau, au poulet et aux boulettes, liée au jaune d''œuf et au citron.', 'algerienne', 'moyen', 20, 50, 6, 2.6, array['halal', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Forme de petites boulettes avec la viande hachée assaisonnée.', 'Fais dorer l''agneau, les boulettes et le poulet en morceaux dans l''huile, avec sel et poivre.', 'Ajoute l''oignon et l''ail mixés, puis le persil haché et le ras el hanout.', 'Verse un demi-verre d''eau bouillante, ajoute le céleri, couvre quelques minutes, puis couvre d''eau et laisse mijoter 30 minutes.', 'Ajoute les vermicelles (pas trop, ils gonflent) et le piment, et laisse cuire 10 à 15 minutes.', 'Hors du feu, mélange le jaune d''œuf avec le jus de citron et un peu de bouillon, verse dans la soupe et ajoute la coriandre.']::text[], '@dar.amrani', 'https://www.tiktok.com/@dar.amrani/video/7487250456100490518', '/recettes/chorba-beida.jpg', 'Image d''illustration générée par IA', null, 'plat', 430, 38, 14, 24, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chorba-beida');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', 'en morceaux', 0
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Agneau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Viande hachée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Blanc de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Ras el hanout'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Vermicelles'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 5
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 6
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Piment vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'branche', null, 8
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Céleri'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 9
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 10
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'le jaune', 11
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 12
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 13
from public.recettes r, public.ingredients i where r.slug = 'chorba-beida' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('poulet-yassa', 'Poulet yassa', 'Le plat sénégalais : poulet mariné au citron et à la moutarde, mijoté avec une montagne d''oignons fondants et des olives.', 'senegalaise', 'moyen', 20, 60, 4, 2.2, array['halal', 'sans_gluten', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Mixe le persil, l''ail, le gingembre, le basilic et l''oignon nouveau pour faire une marinade verte.', 'Assaisonne le poulet avec de l''huile, du sel, du poivre, du jus de citron et 2 cuillères de marinade verte. Laisse au frais au moins 4 heures.', 'Émince les oignons et mélange-les avec la moutarde, le reste de marinade et 4 cuillères de jus de citron.', 'Fais dorer le poulet dans l''huile chaude, puis réserve-le.', 'Fais fondre les oignons dans la même cocotte, remets le poulet et les olives, et laisse mijoter à couvert environ 40 minutes en arrosant le poulet.', 'Sers avec du riz blanc.']::text[], '@cookby.rubi', 'https://www.tiktok.com/@cookby.rubi/video/7275415892282985761', '/recettes/poulet-yassa.jpg', 'Image d''illustration générée par IA', null, 'plat', 720, 48, 72, 26, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'poulet-yassa');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'kg', null, 0
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Pilons de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', 'gros', 1
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 2
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'morceau', null, 4
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Gingembre frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 5
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Basilic'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Moutarde'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 9
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', 'dénoyautées', 10
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Olives vertes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', 'pour servir', 11
from public.recettes r, public.ingredients i where r.slug = 'poulet-yassa' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('palak-paneer-express', 'Palak paneer express', 'Une version rapide du plat indien aux épinards, avec de la Vache qui rit à la place du paneer.', 'indienne', 'facile', 5, 15, 2, 1.4, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Émince l''oignon et fais-le revenir avec l''ail dans l''huile et le beurre.', 'Ajoute les épices et laisse-les griller quelques minutes.', 'Ajoute le coulis de tomate et les épinards, et laisse-les fondre.', 'Ajoute les portions de fromage en morceaux et remue jusqu''à ce que ce soit crémeux. Sers avec du riz.']::text[], '@lapetitechefmumu', 'https://www.tiktok.com/@lapetitechefmumu/video/7335902703933000992', '/recettes/palak-paneer-express.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'palak-paneer-express');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 1
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Coulis de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Épinards'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'portion', 'type Vache qui rit', 9
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Fromage fondu en portions'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'pour servir', 10
from public.recettes r, public.ingredients i where r.slug = 'palak-paneer-express' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('loubia-vege', 'Loubia végé', 'Le ragoût de haricots blancs du Maghreb, à la tomate, au paprika et au cumin, riche en protéines et très économique.', 'maghrebine', 'facile', 15, 40, 4, 0.9, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais tremper les haricots toute la nuit, puis égoutte-les.', 'Fais revenir l''oignon haché et l''ail dans un bon filet d''huile.', 'Ajoute la pulpe de tomate, le concentré, le paprika, le curcuma, du sel et du poivre.', 'Ajoute les haricots et couvre d''eau.', 'Fais cuire 30 minutes à l''autocuiseur, ou environ 1 h 30 à la cocotte, jusqu''à ce qu''ils soient fondants.', 'Ajoute le cumin à la fin et parsème d''herbes.']::text[], '@lesgourmandisesdeloubna', 'https://www.tiktok.com/@lesgourmandisesdeloubna/video/7574120343019769110', '/recettes/loubia-vege.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'loubia-vege');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', 'trempés la veille', 0
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Haricots blancs secs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Pulpe de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'facultatif', 4
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 9
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 10
from public.recettes r, public.ingredients i where r.slug = 'loubia-vege' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('lablabi', 'Lablabi', 'La soupe tunisienne de pois chiches au cumin, à l''harissa et à l''ail, qu''on verse sur du pain.', 'tunisienne', 'facile', 10, 15, 4, 0.8, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Fais cuire les pois chiches dans beaucoup d''eau (15 minutes s''ils sont en conserve, 1 h 30 s''ils sont secs).', 'Assaisonne le bouillon avec du sel, le cumin, l''harissa et l''ail râpé.', 'Mets des morceaux de pain dans chaque bol.', 'Verse les pois chiches et leur bouillon par-dessus, et finis avec un bon filet d''huile d''olive et un peu de citron.']::text[], '@doujamouna', 'https://www.tiktok.com/@doujamouna/video/7282702908452261152', '/recettes/lablabi.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'lablabi');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 800, 'g', 'ou 300 g secs trempés', 0
from public.recettes r, public.ingredients i where r.slug = 'lablabi' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 1
from public.recettes r, public.ingredients i where r.slug = 'lablabi' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'lablabi' and i.nom = 'Harissa'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'tête', null, 3
from public.recettes r, public.ingredients i where r.slug = 'lablabi' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'lablabi' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'tranche', null, 5
from public.recettes r, public.ingredients i where r.slug = 'lablabi' and i.nom = 'Pain rassis'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif', 6
from public.recettes r, public.ingredients i where r.slug = 'lablabi' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('tofu-beurre-cacahuete', 'Tofu au beurre de cacahuète', 'Des cubes de tofu croustillants au four, enrobés d''une sauce coco-cacahuète bien gourmande.', 'fusion', 'facile', 15, 35, 3, 2.2, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Préchauffe le four à 200 °C. Presse le tofu dans un torchon et coupe-le en cubes.', 'Secoue les cubes dans une boîte avec la maïzena pour bien les enrober.', 'Pose-les sur du papier cuisson, badigeonne-les d''huile et fais cuire 30 minutes.', 'Mélange le lait de coco, le beurre de cacahuète, la sauce soja, le jus de citron, le sirop, l''ail et le gingembre.', 'Fais chauffer la sauce à la poêle, ajoute le tofu, mélange pour l''enrober et sers avec du riz.']::text[], '@vegranola', 'https://www.tiktok.com/@vegranola/video/7431231520557370656', '/recettes/tofu-beurre-cacahuete.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'tofu-beurre-cacahuete');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Tofu ferme'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', null, 3
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Lait de coco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'ou sirop d''agave', 6
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Sirop d''érable'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 9
from public.recettes r, public.ingredients i where r.slug = 'tofu-beurre-cacahuete' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pasta-e-fagioli', 'Pasta e fagioli', 'Le plat italien réconfortant de pâtes et haricots cuits ensemble avec légumes, sauge et romarin.', 'italienne', 'facile', 15, 25, 2, 1.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Fais chauffer l''huile avec l''ail entier, la sauge et le romarin 30 secondes.', 'Ajoute la carotte, l''oignon et le céleri en petits dés et fais revenir 5 à 8 minutes.', 'Ajoute le concentré, puis les trois quarts des haricots, la pomme de terre en dés et le bouillon à hauteur.', 'Couvre et laisse cuire 10 minutes, puis ajoute les pâtes et un peu d''eau si besoin.', 'Pendant ce temps, mixe le reste des haricots et ajoute-les pour lier. Laisse cuire le temps des pâtes et sers avec un filet d''huile.']::text[], '@recipesandplaces', 'https://www.tiktok.com/@recipesandplaces/video/7305455293738110240', '/recettes/pasta-e-fagioli.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pasta-e-fagioli');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'type ditalini', 0
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Petites pâtes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'petite', 1
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Haricots borlotti en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'cl', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Bouillon de légumes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'branche', null, 6
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Céleri'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 7
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 8
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'feuille', null, 9
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Sauge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'branche', null, 10
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Romarin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 11
from public.recettes r, public.ingredients i where r.slug = 'pasta-e-fagioli' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('brochettes-tofu-courgette-tsukune', 'Brochettes tofu-courgette façon tsukune', 'Des brochettes végétales inspirées des tsukune japonais, dorées puis laquées dans une sauce soja sucrée.', 'japonaise', 'moyen', 20, 15, 2, 1.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Émiette le tofu avec les doigts, puis râpe par-dessus la courgette, le gingembre et l''ail.', 'Ajoute la maïzena et mélange bien. Avec les mains mouillées, forme 6 boudins autour de piques.', 'Fais-les dorer à feu vif dans l''huile sur toutes les faces, puis réserve-les.', 'Dans la même poêle à feu moyen, mets le sucre et couvre de sauce soja. Attends 30 secondes que le sucre fonde.', 'Remets les brochettes, enrobe-les de sauce et sers sur du riz avec du poivre et du sésame.']::text[], '@healthy.lalou', 'https://www.tiktok.com/@healthy.lalou/video/7404034632301301024', '/recettes/brochettes-tofu-courgette-tsukune.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'brochettes-tofu-courgette-tsukune');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Tofu ferme'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'morceau', 'de 1 cm', 2
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Gingembre frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Riz rond'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 9
from public.recettes r, public.ingredients i where r.slug = 'brochettes-tofu-courgette-tsukune' and i.nom = 'Graines de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('gnocchis-gratines-legumes', 'Gnocchis gratinés aux légumes', 'Un plat au four plein de légumes rôtis, de gnocchis, de sauce tomate et de pesto, gratiné à la mozzarella.', 'italienne', 'facile', 15, 45, 4, 2.3, array['vegetarien', 'halal', 'casher']::text[], array['Préchauffe le four à 200 °C. Coupe le potiron et la courgette en petits cubes d''un centimètre et hache l''oignon.', 'Mets-les dans un grand plat avec l''huile, du sel et du poivre, et fais rôtir 30 minutes en remuant de temps en temps.', 'Sors le plat et ajoute les gnocchis, la sauce tomate et du basilic déchiré.', 'Ajoute le pesto par petites touches et parsème de mozzarella.', 'Remets au four 15 minutes jusqu''à ce que ce soit gratiné.']::text[], '@lizthedietitian', 'https://www.tiktok.com/@lizthedietitian/video/7333330675203919106', '/recettes/gnocchis-gratines-legumes.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'gnocchis-gratines-legumes');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Potiron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'grosse', 1
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Oignon rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Gnocchis'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Sauce tomate au basilic'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Mozzarella râpée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Pesto'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 8
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-gratines-legumes' and i.nom = 'Basilic'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pancakes-banane-avoine', 'Pancakes banane-avoine', 'Des pancakes avec seulement trois ingrédients, sans farine ni sucre ajouté.', 'americaine', 'facile', 5, 10, 1, 0.8, array['vegetarien', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Écrase la banane dans un bol.', 'Ajoute les œufs et les flocons d''avoine, et mélange.', 'Fais cuire de petits pancakes à la poêle avec un peu d''huile, une à deux minutes de chaque côté.', 'Garnis de fruits, de chocolat ou de beurre de cacahuète.']::text[], '@clement_food', 'https://www.tiktok.com/@clement_food/video/7184845443631680774', '/recettes/pancakes-banane-avoine.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 420, 18, 55, 14, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pancakes-banane-avoine');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'pancakes-banane-avoine' and i.nom = 'Banane'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pancakes-banane-avoine' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pancakes-banane-avoine' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pancakes-banane-avoine' and i.nom = 'Huile de coco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('avocado-toast-saumon-oeuf', 'Avocado toast saumon et œuf mollet', 'Des tartines d''avocat écrasé au citron et au paprika, avec saumon fumé, œuf mollet et parmesan.', 'fusion', 'facile', 10, 6, 2, 3, array['halal', 'casher', 'sans_lactose', 'leger']::text[], array['Fais cuire les œufs 6 minutes dans l''eau bouillante, puis passe-les sous l''eau froide et écale-les.', 'Écrase les avocats avec sel, poivre, paprika et jus de citron.', 'Fais griller le pain et étale l''avocat dessus.', 'Ajoute un filet d''huile, une tranche de saumon, l''œuf coupé en deux et quelques copeaux de parmesan.']::text[], '@lea.cooking', 'https://www.tiktok.com/@lea.cooking/video/7353184944904097057', '/recettes/avocado-toast-saumon-oeuf.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 470, 20, 30, 30, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'avocado-toast-saumon-oeuf');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', 'mûrs', 0
from public.recettes r, public.ingredients i where r.slug = 'avocado-toast-saumon-oeuf' and i.nom = 'Avocat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 1
from public.recettes r, public.ingredients i where r.slug = 'avocado-toast-saumon-oeuf' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'avocado-toast-saumon-oeuf' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'tranche', null, 3
from public.recettes r, public.ingredients i where r.slug = 'avocado-toast-saumon-oeuf' and i.nom = 'Pain de campagne'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'avocado-toast-saumon-oeuf' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'avocado-toast-saumon-oeuf' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'tranche', null, 6
from public.recettes r, public.ingredients i where r.slug = 'avocado-toast-saumon-oeuf' and i.nom = 'Saumon fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', 'en copeaux, facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'avocado-toast-saumon-oeuf' and i.nom = 'Parmesan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chia-pudding-mangue-banane', 'Chia pudding mangue-banane', 'Un pudding de graines de chia au lait et au beurre de cacahuète, avec mangue, banane, coco et pistaches.', 'fusion', 'facile', 10, 0, 1, 1.8, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'leger']::text[], array['Mélange le lait, les graines de chia, le miel et le beurre de cacahuète.', 'Laisse prendre au frigo au moins 2 heures, ou toute la nuit.', 'Garnis de mangue et de banane en morceaux, de coco râpée et de pistaches concassées.']::text[], '@hervecuisine', 'https://www.tiktok.com/@hervecuisine/video/7076725170034986246', '/recettes/chia-pudding-mangue-banane.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 390, 11, 45, 19, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chia-pudding-mangue-banane');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'cl', 'ou lait végétal', 0
from public.recettes r, public.ingredients i where r.slug = 'chia-pudding-mangue-banane' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chia-pudding-mangue-banane' and i.nom = 'Graines de chia'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'ou sirop d''agave', 2
from public.recettes r, public.ingredients i where r.slug = 'chia-pudding-mangue-banane' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'ou purée d''amande', 3
from public.recettes r, public.ingredients i where r.slug = 'chia-pudding-mangue-banane' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chia-pudding-mangue-banane' and i.nom = 'Mangue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 5
from public.recettes r, public.ingredients i where r.slug = 'chia-pudding-mangue-banane' and i.nom = 'Banane'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'chia-pudding-mangue-banane' and i.nom = 'Noix de coco râpée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'chia-pudding-mangue-banane' and i.nom = 'Pistaches'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('msemen', 'Msemen', 'Les crêpes feuilletées marocaines à la semoule, pliées en carré et dorées à la poêle.', 'marocaine', 'avance', 40, 20, 7, 0.4, array['vegetarien', 'halal', 'casher']::text[], array['Mélange la farine, 250 g de semoule, le sucre et le sel, puis ajoute environ 35 cl d''eau petit à petit en pétrissant jusqu''à une pâte souple et pas collante.', 'Laisse reposer la pâte 15 minutes dans un sac, puis forme des boules d''environ 130 g sur un plateau huilé et laisse-les reposer 20 à 30 minutes sous film.', 'Mélange le reste de semoule avec la levure chimique.', 'Sur un plan huilé, étale chaque boule très finement, badigeonne de beurre fondu, saupoudre de semoule et plie en carré.', 'Aplatis légèrement et fais cuire à la poêle chaude quelques minutes de chaque côté jusqu''à ce que ce soit doré.']::text[], '@gourmandises_by_nora', 'https://www.tiktok.com/@gourmandises_by_nora/video/7380415976426179872', '/recettes/msemen.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'msemen');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'msemen' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', 'dont un peu pour le pliage', 1
from public.recettes r, public.ingredients i where r.slug = 'msemen' and i.nom = 'Semoule extra fine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'msemen' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 3
from public.recettes r, public.ingredients i where r.slug = 'msemen' and i.nom = 'Levure chimique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', null, 4
from public.recettes r, public.ingredients i where r.slug = 'msemen' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 80, 'g', 'fondu', 5
from public.recettes r, public.ingredients i where r.slug = 'msemen' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('baghrir', 'Baghrir', 'Les crêpes marocaines mille trous, légères et moelleuses, faites au blender et cuites d''un seul côté.', 'marocaine', 'facile', 10, 25, 6, 0.4, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Dans le blender, mets la semoule, la farine, le sucre, une pincée de sel, la levure chimique et la levure boulangère.', 'Ajoute 4 verres d''eau tiède (le même verre) et mixe 5 minutes à pleine vitesse.', 'Laisse reposer jusqu''à ce que la pâte fasse des bulles.', 'Verse une louche dans une poêle antiadhésive chaude et fais cuire d''un seul côté, sans retourner, jusqu''à ce que le dessus soit couvert de trous et sec.', 'Sers avec du beurre fondu et du miel.']::text[], '@habiba_cooks', 'https://www.tiktok.com/@habiba_cooks/video/7478324489063845142', '/recettes/baghrir.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'baghrir');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'verre', null, 0
from public.recettes r, public.ingredients i where r.slug = 'baghrir' and i.nom = 'Semoule extra fine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'verre', null, 1
from public.recettes r, public.ingredients i where r.slug = 'baghrir' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'baghrir' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 3
from public.recettes r, public.ingredients i where r.slug = 'baghrir' and i.nom = 'Levure chimique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'g', 'fraîche, ou 1 c. à soupe de sèche', 4
from public.recettes r, public.ingredients i where r.slug = 'baghrir' and i.nom = 'Levure boulangère'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', 'pour servir', 5
from public.recettes r, public.ingredients i where r.slug = 'baghrir' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', 'pour servir', 6
from public.recettes r, public.ingredients i where r.slug = 'baghrir' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('oeufs-four-epinards-cottage', 'Œufs au four épinards et cottage cheese', 'Un petit-déjeuner à préparer pour la semaine : œufs, cottage cheese, épinards et poivron cuits au four.', 'fusion', 'facile', 10, 25, 4, 1.4, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'leger']::text[], array['Préchauffe le four à 180 °C et huile un plat.', 'Hache les épinards, les oignons nouveaux et le poivron.', 'Mélange-les dans le plat avec le cottage cheese, les œufs, du sel et du poivre.', 'Parsème de feta et fais cuire 20 à 25 minutes.', 'Coupe en 4 parts : ça se garde quelques jours au frigo.']::text[], '@doctorbowl', 'https://www.tiktok.com/@doctorbowl/video/7462842134178172192', '/recettes/oeufs-four-epinards-cottage.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 190, 16, 5, 11, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'oeufs-four-epinards-cottage');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 0
from public.recettes r, public.ingredients i where r.slug = 'oeufs-four-epinards-cottage' and i.nom = 'Épinards'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'oeufs-four-epinards-cottage' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'oeufs-four-epinards-cottage' and i.nom = 'Poivron rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'oeufs-four-epinards-cottage' and i.nom = 'Cottage cheese'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'oeufs-four-epinards-cottage' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', 'facultatif', 5
from public.recettes r, public.ingredients i where r.slug = 'oeufs-four-epinards-cottage' and i.nom = 'Feta'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('muffin-anglais-oeuf-avocat', 'Muffin anglais œuf-avocat', 'Un muffin anglais grillé garni de fromage frais, poivrons grillés, avocat et œuf au plat, pour un brunch.', 'americaine', 'facile', 5, 5, 1, 2.2, array['vegetarien', 'halal', 'casher']::text[], array['Coupe l''avocat en fines tranches.', 'Fais cuire l''œuf au plat avec un peu d''huile, du sel et du poivre.', 'Coupe le muffin en deux et fais-le griller.', 'Étale le fromage frais sur les deux faces, puis ajoute les poivrons, l''avocat et l''œuf.']::text[], '@clement_food', 'https://www.tiktok.com/@clement_food/video/7203029950272703749', '/recettes/muffin-anglais-oeuf-avocat.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'muffin-anglais-oeuf-avocat');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'muffin-anglais-oeuf-avocat' and i.nom = 'Muffin anglais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'muffin-anglais-oeuf-avocat' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'muffin-anglais-oeuf-avocat' and i.nom = 'Avocat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', 'en bocal', 3
from public.recettes r, public.ingredients i where r.slug = 'muffin-anglais-oeuf-avocat' and i.nom = 'Poivrons grillés'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'muffin-anglais-oeuf-avocat' and i.nom = 'Fromage frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('shakshuka-express-cottage', 'Shakshuka express au cottage cheese', 'Une version rapide de la shakshuka avec des tomates fondues, du cottage cheese pour les protéines et des œufs coulants.', 'moyen_orientale', 'facile', 5, 15, 1, 1.8, array['vegetarien', 'halal', 'casher', 'leger']::text[], array['Fais cuire les tomates dans l''huile avec sel, poivre et piment, jusqu''à ce qu''elles soient fondantes.', 'Dépose des cuillerées de cottage cheese dans la poêle.', 'Casse les œufs par-dessus et couvre jusqu''à la cuisson que tu aimes.', 'Fais griller le pain, frotte-le avec l''ail et sers la shakshuka dessus.']::text[], '@momnutritionist', 'https://www.tiktok.com/@momnutritionist/video/7457357120132959534', '/recettes/shakshuka-express-cottage.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 480, 30, 40, 22, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'shakshuka-express-cottage');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 0
from public.recettes r, public.ingredients i where r.slug = 'shakshuka-express-cottage' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'ou tomates en dés', 1
from public.recettes r, public.ingredients i where r.slug = 'shakshuka-express-cottage' and i.nom = 'Tomates cerises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 2
from public.recettes r, public.ingredients i where r.slug = 'shakshuka-express-cottage' and i.nom = 'Piment en flocons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 110, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'shakshuka-express-cottage' and i.nom = 'Cottage cheese'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'shakshuka-express-cottage' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'tranche', null, 5
from public.recettes r, public.ingredients i where r.slug = 'shakshuka-express-cottage' and i.nom = 'Pain au levain'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 6
from public.recettes r, public.ingredients i where r.slug = 'shakshuka-express-cottage' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pancakes-avoine-sans-banane', 'Pancakes avoine sans banane', 'Des pancakes moelleux mixés avec skyr, avoine et œuf, avec des pépites de chocolat.', 'americaine', 'facile', 5, 10, 1, 1.4, array['vegetarien', 'halal', 'casher', 'prise_de_masse']::text[], array['Mixe le skyr, les flocons d''avoine, l''œuf, la levure, le sirop d''érable et un peu de vanille si tu veux.', 'Ajoute les pépites de chocolat.', 'Fais cuire de petits pancakes dans une poêle légèrement huilée, en les retournant quand des bulles apparaissent.', 'Divise les quantités par deux si tu veux un petit-déjeuner plus léger.']::text[], '@elisxxdrs', 'https://www.tiktok.com/@elisxxdrs/video/7359263453443394848', '/recettes/pancakes-avoine-sans-banane.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 560, 34, 65, 16, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pancakes-avoine-sans-banane');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'ou fromage blanc', 0
from public.recettes r, public.ingredients i where r.slug = 'pancakes-avoine-sans-banane' and i.nom = 'Skyr'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pancakes-avoine-sans-banane' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pancakes-avoine-sans-banane' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pancakes-avoine-sans-banane' and i.nom = 'Levure chimique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pancakes-avoine-sans-banane' and i.nom = 'Sirop d''érable'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pancakes-avoine-sans-banane' and i.nom = 'Pépites de chocolat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('banana-bread-proteine', 'Banana bread protéiné', 'Un banana bread riche en protéines avec skyr, œufs et chocolat noir, pour le goûter ou le petit-déjeuner.', 'americaine', 'facile', 15, 40, 10, 0.8, array['vegetarien', 'halal', 'casher', 'prise_de_masse']::text[], array['Préchauffe le four à 200 °C.', 'Écrase les bananes, puis ajoute les œufs et le skyr.', 'Ajoute la farine, les flocons, la levure, l''édulcorant et le lait, et mélange.', 'Ajoute le chocolat en morceaux.', 'Verse dans un moule à cake et fais cuire 35 à 40 minutes.']::text[], '@chloefitnutrition', 'https://www.tiktok.com/@chloefitnutrition/video/7231985286073290010', '/recettes/banana-bread-proteine.jpg', 'Image d''illustration générée par IA', null, 'gouter', 250, 11, 34, 7, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'banana-bread-proteine');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', 'bien mûres, 400 g', 0
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Banane'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'ou fromage blanc', 2
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Skyr'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', 'pour la version prise de masse', 4
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 5
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Levure chimique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', 'ou 30 g de sucre', 6
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Édulcorant'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Chocolat noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', null, 8
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-proteine' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('gateau-yaourt-marbre', 'Gâteau au yaourt marbré', 'Le gâteau au yaourt de notre enfance, en version marbrée vanille-chocolat, avec le pot pour mesurer.', 'francaise', 'facile', 15, 35, 8, 0.5, array['vegetarien', 'halal', 'casher']::text[], array['Préchauffe le four à 180 °C et beurre un moule.', 'Mélange le yaourt, le sucre, le sucre vanillé et les œufs, puis la farine, la levure et l''huile, en mesurant avec le pot de yaourt.', 'Partage la pâte en deux et ajoute le cacao dans une moitié.', 'Verse les deux pâtes en alternant dans le moule et trace des volutes avec un couteau.', 'Fais cuire environ 35 minutes, jusqu''à ce que la lame ressorte sèche.']::text[], '@macuisine976', 'https://www.tiktok.com/@macuisine976/video/7239394745217207579', '/recettes/gateau-yaourt-marbre.jpg', 'Image d''illustration générée par IA', null, 'gouter', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'gateau-yaourt-marbre');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pot', null, 0
from public.recettes r, public.ingredients i where r.slug = 'gateau-yaourt-marbre' and i.nom = 'Yaourt nature'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pot', null, 1
from public.recettes r, public.ingredients i where r.slug = 'gateau-yaourt-marbre' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pot', null, 2
from public.recettes r, public.ingredients i where r.slug = 'gateau-yaourt-marbre' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pot', null, 3
from public.recettes r, public.ingredients i where r.slug = 'gateau-yaourt-marbre' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'gateau-yaourt-marbre' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 5
from public.recettes r, public.ingredients i where r.slug = 'gateau-yaourt-marbre' and i.nom = 'Levure chimique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'gateau-yaourt-marbre' and i.nom = 'Cacao en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 7
from public.recettes r, public.ingredients i where r.slug = 'gateau-yaourt-marbre' and i.nom = 'Sucre vanillé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('crepes-faciles', 'Crêpes faciles', 'La pâte à crêpes simple pour une quinzaine de crêpes, parfaite pour le goûter.', 'francaise', 'facile', 10, 30, 5, 0.4, array['vegetarien', 'halal', 'casher']::text[], array['Mélange la farine tamisée, une pincée de sel, le sucre et le sucre vanillé.', 'Verse la moitié du lait en fouettant, puis les œufs, puis le reste du lait.', 'Ajoute le beurre fondu. Si tu peux, laisse reposer la pâte une nuit.', 'Fais cuire les crêpes une à une dans une poêle chaude légèrement beurrée.']::text[], '@cook.withus__', 'https://www.tiktok.com/@cook.withus__/video/7440154225243360544', '/recettes/crepes-faciles.jpg', 'Image d''illustration générée par IA', null, 'gouter', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'crepes-faciles');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'crepes-faciles' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'cl', null, 1
from public.recettes r, public.ingredients i where r.slug = 'crepes-faciles' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'crepes-faciles' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', 'fondu', 3
from public.recettes r, public.ingredients i where r.slug = 'crepes-faciles' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'crepes-faciles' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 5
from public.recettes r, public.ingredients i where r.slug = 'crepes-faciles' and i.nom = 'Sucre vanillé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('churros-sans-oeufs', 'Churros sans œufs', 'Des churros maison avec seulement de la farine, de l''eau, du sucre et du sel, frits et roulés dans le sucre.', 'espagnole', 'moyen', 15, 20, 4, 0.5, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Porte à ébullition 40 cl d''eau avec une pincée de sel et une cuillère de sucre.', 'Verse la farine d''un coup et mélange sans arrêt, puis termine hors du feu. Il faut de la force : un robot aide.', 'Mets la pâte dans une poche à douille cannelée solide.', 'Fais couler des boudins dans l''huile bien chaude et fais-les dorer, puis égoutte-les.', 'Roule-les dans le sucre.']::text[], '@quelle.recette', 'https://www.tiktok.com/@quelle.recette/video/7179663932804615429', '/recettes/churros-sans-oeufs.jpg', 'Image d''illustration générée par IA', null, 'gouter', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'churros-sans-oeufs');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'churros-sans-oeufs' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', 'dont pour l''enrobage', 1
from public.recettes r, public.ingredients i where r.slug = 'churros-sans-oeufs' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'cl', 'pour la friture', 2
from public.recettes r, public.ingredients i where r.slug = 'churros-sans-oeufs' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('onigiri-thon-mayo', 'Onigiri thon-mayo', 'Les boulettes de riz japonaises farcies au thon et à la mayonnaise au wasabi, à emporter partout.', 'japonaise', 'moyen', 20, 15, 3, 1.2, array['halal', 'casher', 'sans_lactose']::text[], array['Rince le riz 3 ou 4 fois.', 'Mets-le dans une casserole, couvre d''eau en dépassant d''une phalange, et fais cuire 15 minutes à petite ébullition sans ouvrir. Laisse tiédir.', 'Mélange le thon émietté avec la mayonnaise et le wasabi.', 'Avec les mains mouillées et salées, prends une boule de riz, creuse le centre, ajoute la farce et referme en triangle.', 'Entoure d''une bande de nori au moment de manger.']::text[], '@gastronogeekofficiel', 'https://www.tiktok.com/@gastronogeekofficiel/video/7277606680865623328', '/recettes/onigiri-thon-mayo.jpg', 'Image d''illustration générée par IA', null, 'encas', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'onigiri-thon-mayo');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'à sushi', 0
from public.recettes r, public.ingredients i where r.slug = 'onigiri-thon-mayo' and i.nom = 'Riz rond'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'boîte', null, 1
from public.recettes r, public.ingredients i where r.slug = 'onigiri-thon-mayo' and i.nom = 'Thon au naturel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 2
from public.recettes r, public.ingredients i where r.slug = 'onigiri-thon-mayo' and i.nom = 'Wasabi'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'onigiri-thon-mayo' and i.nom = 'Mayonnaise'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', 'facultatif', 4
from public.recettes r, public.ingredients i where r.slug = 'onigiri-thon-mayo' and i.nom = 'Feuilles de nori'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('energy-balls-avoine-dattes', 'Energy balls avoine-dattes', 'Des bouchées énergétiques sans cuisson à l''avoine, aux dattes et au cacao, idéales pour le sport ou la rando.', 'reunionnaise', 'facile', 15, 0, 10, 0.8, array['vegetarien', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Mixe tous les ingrédients ensemble, ou les solides un par un si ton mixeur est petit.', 'Ajuste avec le lait jusqu''à ce que la pâte se tienne.', 'Roule en une vingtaine de boules (une portion, c''est deux boules).', 'Garde-les une semaine au frigo ou un mois au congélateur.']::text[], '@carybefit', 'https://www.tiktok.com/@carybefit/video/7392137670719245601', '/recettes/energy-balls-avoine-dattes.jpg', 'Image d''illustration générée par IA', null, 'encas', 220, 8, 28, 8, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'energy-balls-avoine-dattes');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 35, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Graines de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Graines de chia'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 70, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Poudre d''amande'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 25, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Noix de coco râpée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Cacao en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Whey'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'dénoyautées', 7
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Dattes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 8, 'cl', null, 10
from public.recettes r, public.ingredients i where r.slug = 'energy-balls-avoine-dattes' and i.nom = 'Lait végétal'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('barres-proteinees-sans-cuisson', 'Barres protéinées sans cuisson', 'Quatre ingrédients, aucune cuisson : des barres à l''avoine, au beurre de cacahuète, au miel et à la whey.', 'americaine', 'facile', 10, 0, 10, 0.9, array['vegetarien', 'halal', 'casher', 'prise_de_masse']::text[], array['Mélange les flocons et la whey dans un grand saladier.', 'Fais tiédir le beurre de cacahuète avec le miel 15 à 20 secondes au micro-ondes.', 'Verse sur le mélange sec et mélange bien.', 'Tasse la pâte dans un plat recouvert de papier cuisson.', 'Laisse 1 à 2 heures au frigo, puis coupe en 10 barres.']::text[], '@jakedornn', 'https://www.tiktok.com/@jakedornn/video/7545618250244050207', '/recettes/barres-proteinees-sans-cuisson.jpg', 'Image d''illustration générée par IA', null, 'encas', 300, 20, 32, 11, false, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'barres-proteinees-sans-cuisson');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 270, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'barres-proteinees-sans-cuisson' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'barres-proteinees-sans-cuisson' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 170, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'barres-proteinees-sans-cuisson' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'barres-proteinees-sans-cuisson' and i.nom = 'Whey'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('edamame-croustillants', 'Edamame croustillants', 'Des edamame assaisonnés et rôtis au air fryer, un encas salé croquant et riche en protéines.', 'japonaise', 'facile', 5, 15, 2, 1.2, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Mélange les edamame avec tous les assaisonnements dans un bol.', 'Fais cuire 10 à 15 minutes à 180 °C au air fryer, jusqu''à ce qu''ils soient croustillants (ou environ 20 minutes au four).']::text[], '@broccoli_mum', 'https://www.tiktok.com/@broccoli_mum/video/7235381281842941211', '/recettes/edamame-croustillants.jpg', 'Image d''illustration générée par IA', null, 'encas', 140, 12, 9, 5, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'edamame-croustillants');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'edamame-croustillants' and i.nom = 'Edamame écossés'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.25, 'c. à café', null, 1
from public.recettes r, public.ingredients i where r.slug = 'edamame-croustillants' and i.nom = 'Oignon en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 2
from public.recettes r, public.ingredients i where r.slug = 'edamame-croustillants' and i.nom = 'Sel à l''ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pincée', null, 3
from public.recettes r, public.ingredients i where r.slug = 'edamame-croustillants' and i.nom = 'Paprika fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'edamame-croustillants' and i.nom = 'Levure maltée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'edamame-croustillants' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'edamame-croustillants' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('houmous-maison', 'Houmous maison', 'Un houmous très crémeux façon restaurant libanais, avec tahiné, citron et une touche de yaourt grec.', 'moyen_orientale', 'facile', 15, 0, 6, 0.7, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Égoutte et rince bien les pois chiches. Retire leur peau si tu as le temps, c''est plus lisse.', 'Mixe-les avec le tahiné, le jus du citron, l''ail, l''huile, le sel, le poivre et le cumin.', 'Ajoute le yaourt grec à la fin et mixe encore jusqu''à ce que ce soit très crémeux.', 'Sers avec du persil, un filet d''huile et des légumes ou du pain.']::text[], '@by_nads_ben', 'https://www.tiktok.com/@by_nads_ben/video/7193053873886579973', '/recettes/houmous-maison.jpg', 'Image d''illustration générée par IA', null, 'encas', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'houmous-maison');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'houmous-maison' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 75, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'houmous-maison' and i.nom = 'Tahiné'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'houmous-maison' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'houmous-maison' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'houmous-maison' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 5
from public.recettes r, public.ingredients i where r.slug = 'houmous-maison' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 6
from public.recettes r, public.ingredients i where r.slug = 'houmous-maison' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pot', null, 7
from public.recettes r, public.ingredients i where r.slug = 'houmous-maison' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('banana-bread-gourmand', 'Banana bread gourmand', 'Le banana bread ultime sans balance : bananes, compote, chocolat, noix de pécan et beurre de cacahuète.', 'americaine', 'facile', 15, 45, 10, 0.9, array['vegetarien', 'halal', 'casher']::text[], array['Préchauffe le four à 210 °C chaleur tournante.', 'Écrase 3 bananes, puis ajoute les œufs, le petit-suisse, la compote et le lait. Garde le pot de compote pour mesurer.', 'Ajoute 3 pots de farine, la levure, le chocolat et les noix, et mélange.', 'Verse dans un moule à cake, ajoute le beurre de cacahuète en volutes, la dernière banane coupée en deux et le sucre de coco.', 'Fais cuire environ 45 minutes.']::text[], '@laurenbouffe', 'https://www.tiktok.com/@laurenbouffe/video/7461555768043523350', '/recettes/banana-bread-gourmand.jpg', 'Image d''illustration générée par IA', null, 'gouter', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'banana-bread-gourmand');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', 'bien mûres, dont une pour le dessus', 0
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Banane'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'ou 2 c. à soupe de skyr', 2
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Petit-suisse'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pot', null, 3
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Compote de pomme'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 180, 'g', '3 pots de compote', 5
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'sachet', null, 6
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Levure chimique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Pépites de chocolat'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Noix de pécan'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'ou cassonade', 10
from public.recettes r, public.ingredients i where r.slug = 'banana-bread-gourmand' and i.nom = 'Sucre de coco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pad-thai-tofu', 'Pad thaï au tofu', 'Un pad thaï accessible aux légumes et au tofu, avec œufs, cacahuètes et citron vert.', 'thailandaise', 'facile', 15, 15, 2, 2, array['vegetarien', 'sans_lactose', 'casher']::text[], array['Fais tremper ou cuire les nouilles selon le paquet.', 'Mélange la sauce : sauce de poisson, cassonade, sauce soja, vinaigre, concentré, ail en poudre et piment.', 'Fais dorer le tofu en cubes dans l''huile, puis réserve-le.', 'Fais sauter l''ail, l''échalote, la carotte et la courgette en bâtonnets, puis brouille les œufs dans le wok.', 'Ajoute les nouilles, la sauce et le tofu, et mélange.', 'Sers avec l''oignon nouveau, les pousses de soja, les cacahuètes et le citron vert.']::text[], '@dash.of.honey', 'https://www.tiktok.com/@dash.of.honey/video/7402349104937979141', '/recettes/pad-thai-tofu.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Sauce de poisson","par":"Sauce soja","regimes":["vegetarien","casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pad-thai-tofu');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Nouilles de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Tofu ferme'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'ou sauce soja pour rester végétarien', 2
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Sauce de poisson'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Cassonade'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Vinaigre de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Ail en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 8
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Piment en flocons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 10
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 11
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Échalote'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 12
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 13
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 14
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 15
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 16
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 17
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Pousses de soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 18
from public.recettes r, public.ingredients i where r.slug = 'pad-thai-tofu' and i.nom = 'Cacahuètes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('tortilla-patatas-micro-ondes', 'Tortilla de patatas légère', 'Une tortilla espagnole avec seulement 3 cuillères d''huile d''olive, les pommes de terre cuites au micro-ondes.', 'espagnole', 'facile', 10, 25, 4, 0.9, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'sans_lactose', 'leger']::text[], array['Épluche les pommes de terre et coupe-les en fines lamelles régulières, émince l''échalote.', 'Mélange-les dans un plat avec du sel et 2 cuillères d''huile, et passe 8 minutes au micro-ondes à pleine puissance.', 'Remue et remets 8 minutes, jusqu''à ce qu''elles soient tendres.', 'Bats les œufs avec du sel, ajoute les pommes de terre et mélange.', 'Fais chauffer la dernière cuillère d''huile dans une poêle de 20 cm, verse et fais cuire à feu moyen, puis retourne avec une assiette et termine la cuisson.']::text[], '@paufeel', 'https://www.tiktok.com/@paufeel/video/7494216870204116246', '/recettes/tortilla-patatas-micro-ondes.jpg', 'Image d''illustration générée par IA', null, 'plat', 310, 17, 26, 15, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'tortilla-patatas-micro-ondes');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', 'grosses', 0
from public.recettes r, public.ingredients i where r.slug = 'tortilla-patatas-micro-ondes' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 8, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'tortilla-patatas-micro-ondes' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', 'ou un demi-oignon', 2
from public.recettes r, public.ingredients i where r.slug = 'tortilla-patatas-micro-ondes' and i.nom = 'Échalote'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'tortilla-patatas-micro-ondes' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('gnocchis-courgettes-haricots', 'Gnocchis courgettes et haricots', 'Des gnocchis rendus plus rassasiants avec des haricots et une crème de courgette au basilic et au citron.', 'italienne', 'facile', 10, 15, 1, 2, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Fais chauffer l''huile avec l''ail et fais cuire la courgette en dés, avec un peu d''eau si besoin.', 'Prends les deux tiers de la courgette et mixe-les avec 50 g de haricots, le basilic, l''ail et un peu d''eau froide pour faire une crème lisse.', 'Fais cuire les gnocchis.', 'Mélange-les avec le reste de courgette et de haricots, la crème et le zeste de citron.']::text[], '@elisamangiarsano', 'https://www.tiktok.com/@elisamangiarsano/video/7381146312508443937', '/recettes/gnocchis-courgettes-haricots.jpg', 'Image d''illustration générée par IA', null, 'plat', 520, 18, 95, 8, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'gnocchis-courgettes-haricots');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-courgettes-haricots' and i.nom = 'Gnocchis'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 140, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-courgettes-haricots' and i.nom = 'Haricots blancs en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'grosse', 2
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-courgettes-haricots' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 3
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-courgettes-haricots' and i.nom = 'Basilic'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 4
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-courgettes-haricots' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', 'le zeste', 5
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-courgettes-haricots' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'gnocchis-courgettes-haricots' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chorba-frik', 'Chorba frik', 'La soupe tunisienne du Ramadan à l''orge concassée et à la viande, relevée à la harissa et au ras el hanout.', 'tunisienne', 'facile', 15, 60, 4, 1.8, array['halal', 'sans_lactose', 'prise_de_masse', 'casher']::text[], array['Fais dorer l''oignon finement haché et la viande en morceaux dans l''huile.', 'Ajoute le sel, le poivre et les épices, puis le concentré et la harissa.', 'Verse 75 cl d''eau chaude, ajoute le laurier et laisse cuire environ 45 minutes, jusqu''à ce que la viande soit tendre.', 'Ajoute l''orge en pluie en remuant et laisse cuire 15 minutes.', 'À la fin, ajoute le persil et l''ail hachés.']::text[], '@ikrcook', 'https://www.tiktok.com/@ikrcook/video/7348403717676289312', '/recettes/chorba-frik.jpg', 'Image d''illustration générée par IA', null, 'plat', 380, 30, 18, 20, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chorba-frik');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', 'ou veau, bœuf', 2
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Agneau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Ras el hanout'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Harissa'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'feuille', null, 8
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Laurier'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', 'frik ou semoule d''orge', 9
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Orge concassée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 10
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 11
from public.recettes r, public.ingredients i where r.slug = 'chorba-frik' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('tofu-caramelise-soja-erable', 'Tofu caramélisé soja-érable', 'Des cubes de tofu croustillants, caramélisés dans une sauce soja, sirop d''érable, ail et gingembre.', 'fusion', 'facile', 10, 15, 2, 1.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Coupe le tofu en petits cubes et enrobe-les de farine et de paprika.', 'Fais-les griller environ 10 minutes dans l''huile jusqu''à ce qu''ils soient croustillants, puis réserve.', 'Mélange la sauce soja, le sirop d''érable, l''huile de sésame, l''ail et le gingembre râpés.', 'Verse la sauce dans la poêle avec le tofu et laisse caraméliser 3 à 4 minutes.', 'Sers avec du sésame, de la coriandre, du citron et du riz.']::text[], '@les_tips_de_cam', 'https://www.tiktok.com/@les_tips_de_cam/video/7476158228833881366', '/recettes/tofu-caramelise-soja-erable.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'tofu-caramelise-soja-erable');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Tofu ferme'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 2
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Sirop d''érable'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 6
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'morceau', 'de 1 cm', 7
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Gingembre frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Huile de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 9
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Graines de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'facultatif', 10
from public.recettes r, public.ingredients i where r.slug = 'tofu-caramelise-soja-erable' and i.nom = 'Coriandre fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chia-parfait-framboise-proteine', 'Chia parfait framboise protéiné', 'Des verrines de chia pudding aux framboises et de yaourt grec, environ 25 g de protéines par portion.', 'fusion', 'facile', 10, 0, 2, 2, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'leger']::text[], array['Mixe 130 g de framboises avec le lait, le sirop et la vanille.', 'Verse dans un bocal, ajoute les graines de chia et mélange.', 'Laisse prendre au frigo 2 heures ou toute la nuit.', 'Monte les verrines en alternant chia pudding, yaourt grec et framboises.']::text[], '@fitfoodieselma', 'https://www.tiktok.com/@fitfoodieselma/video/7417498431255498017', '/recettes/chia-parfait-framboise-proteine.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', 330, 25, 33, 10, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chia-parfait-framboise-proteine');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 260, 'g', 'dont la moitié pour le dessus', 0
from public.recettes r, public.ingredients i where r.slug = 'chia-parfait-framboise-proteine' and i.nom = 'Framboises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 18, 'cl', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chia-parfait-framboise-proteine' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', 'ou miel', 2
from public.recettes r, public.ingredients i where r.slug = 'chia-parfait-framboise-proteine' and i.nom = 'Sirop d''érable'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chia-parfait-framboise-proteine' and i.nom = 'Extrait de vanille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chia-parfait-framboise-proteine' and i.nom = 'Graines de chia'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 380, 'g', 'allégé', 5
from public.recettes r, public.ingredients i where r.slug = 'chia-parfait-framboise-proteine' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('cookies-beurre-cacahuete', 'Cookies healthy au beurre de cacahuète', 'Des cookies moelleux sans beurre ni œufs, à la compote, au beurre de cacahuète, à l''avoine et au chocolat noir.', 'americaine', 'facile', 10, 7, 8, 0.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Préchauffe le four à 200 °C.', 'Mélange la compote, le sucre et le beurre de cacahuète.', 'Ajoute les flocons d''avoine (entiers ou mixés en poudre) et la levure, puis le chocolat en morceaux.', 'Forme des boules, aplatis-les sur une plaque recouverte de papier cuisson.', 'Fais cuire 6 à 7 minutes : ils durcissent en refroidissant.']::text[], '@juliaime.nutrition', 'https://www.tiktok.com/@juliaime.nutrition/video/7345067079244008736', '/recettes/cookies-beurre-cacahuete.jpg', 'Image d''illustration générée par IA', null, 'gouter', 183, 3.8, 28, 5.8, false, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'cookies-beurre-cacahuete');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'sans sucre ajouté', 0
from public.recettes r, public.ingredients i where r.slug = 'cookies-beurre-cacahuete' and i.nom = 'Compote de pomme'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 80, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'cookies-beurre-cacahuete' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'cookies-beurre-cacahuete' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'cookies-beurre-cacahuete' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 4
from public.recettes r, public.ingredients i where r.slug = 'cookies-beurre-cacahuete' and i.nom = 'Levure chimique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'cookies-beurre-cacahuete' and i.nom = 'Chocolat noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('tiramisu-classique', 'Tiramisu classique', 'Le grand classique italien : biscuits imbibés de café et crème légère au mascarpone, à préparer la veille.', 'italienne', 'moyen', 25, 0, 6, 1.3, array['vegetarien', 'halal', 'casher']::text[], array['Sépare les blancs des jaunes. Fouette les jaunes avec le sucre vanillé jusqu''à ce qu''ils deviennent mousseux.', 'Ajoute le mascarpone et mélange pour obtenir une crème lisse.', 'Monte les blancs en neige en ajoutant le sucre petit à petit, puis incorpore-les délicatement à la crème.', 'Verse le café dans une assiette creuse. Passe les biscuits un par un dans le café, rapidement, et tapisse le fond d''un plat.', 'Étale la moitié de la crème, refais une couche de biscuits, puis termine avec le reste de crème.', 'Couvre et laisse au frigo au moins 4 h, idéalement une nuit. Saupoudre de cacao juste avant de servir.', 'Les œufs restent crus : utilise des œufs très frais et évite pour les femmes enceintes.']::text[], '@mealou15', 'https://www.tiktok.com/@mealou15/video/7355208903216483617', '/recettes/tiramisu-classique.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'tiramisu-classique');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'tiramisu-classique' and i.nom = 'Mascarpone'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', 'jaunes et blancs séparés', 1
from public.recettes r, public.ingredients i where r.slug = 'tiramisu-classique' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'tiramisu-classique' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 3
from public.recettes r, public.ingredients i where r.slug = 'tiramisu-classique' and i.nom = 'Sucre vanillé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'tiramisu-classique' and i.nom = 'Biscuits à la cuillère'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'verre', 'fort, refroidi', 5
from public.recettes r, public.ingredients i where r.slug = 'tiramisu-classique' and i.nom = 'Café'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'non sucré', 6
from public.recettes r, public.ingredients i where r.slug = 'tiramisu-classique' and i.nom = 'Cacao en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('mousse-chocolat-2-ingredients', 'Mousse au chocolat 2 ingrédients', 'Juste du chocolat noir et des blancs d''œufs : une mousse aérienne, sans sucre ajouté, prête en 30 minutes.', 'francaise', 'facile', 15, 5, 4, 0.9, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Fais fondre le chocolat dans une casserole à feu très doux, sans jamais chauffer fort.', 'Pendant ce temps, monte les blancs en neige bien ferme au batteur électrique : ils doivent ressembler à de la mousse à raser.', 'Mélange d''abord une petite partie des blancs au chocolat fondu pour le détendre.', 'Ajoute le reste des blancs et incorpore délicatement, en soulevant la masse, sans casser la mousse.', 'Verse dans des verres ou des ramequins et place au frais : c''est prêt au bout d''une trentaine de minutes.']::text[], '@dr.jimmy.mohamed', 'https://www.tiktok.com/@dr.jimmy.mohamed/video/7476923604282723606', '/recettes/mousse-chocolat-2-ingredients.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'mousse-chocolat-2-ingredients');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', '55 à 70 %', 0
from public.recettes r, public.ingredients i where r.slug = 'mousse-chocolat-2-ingredients' and i.nom = 'Chocolat noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'pièce', 'seulement les blancs (150 à 200 g)', 1
from public.recettes r, public.ingredients i where r.slug = 'mousse-chocolat-2-ingredients' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('fondant-patate-douce-chocolat', 'Fondant patate douce et chocolat', 'Un fondant sans farine ni œufs, juste de la patate douce et du chocolat noir mixés, qui prend au frais.', 'francaise', 'facile', 15, 20, 8, 0.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'leger']::text[], array['Épluche la patate douce, coupe-la en morceaux et fais-la cuire à l''eau ou à la vapeur jusqu''à ce qu''elle soit bien tendre.', 'Fais fondre le chocolat au bain-marie.', 'Mixe la patate douce avec le chocolat fondu, et un peu de sirop d''agave si tu veux plus sucré.', 'Tapisse un petit moule de film alimentaire en le laissant dépasser, puis verse la préparation.', 'Laisse prendre 4 h au frigo, démoule et saupoudre de noix de coco râpée.']::text[], '@750g', 'https://www.tiktok.com/@750g/video/7327252921438063905', '/recettes/fondant-patate-douce-chocolat.jpg', 'Image d''illustration générée par IA', null, 'dessert', 250, 3.5, 28, 13, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'fondant-patate-douce-chocolat');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 600, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'fondant-patate-douce-chocolat' and i.nom = 'Patate douce'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'fondant-patate-douce-chocolat' and i.nom = 'Chocolat noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'facultatif, ou du miel', 2
from public.recettes r, public.ingredients i where r.slug = 'fondant-patate-douce-chocolat' and i.nom = 'Sirop d''agave'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'pour le dessus', 3
from public.recettes r, public.ingredients i where r.slug = 'fondant-patate-douce-chocolat' and i.nom = 'Noix de coco râpée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('mango-sticky-rice', 'Mango sticky rice au cuiseur à riz', 'Le dessert thaï au riz gluant et lait de coco, servi avec de la mangue fraîche. Le cuiseur à riz fait le gros du travail.', 'thailandaise', 'facile', 10, 30, 4, 1.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Rince le riz gluant plusieurs fois, puis fais-le cuire au cuiseur à riz avec 30 cl d''eau.', 'Fais chauffer la crème de coco avec le sucre et une grosse pincée de sel, sans faire bouillir.', 'Verse la moitié de cette sauce sur le riz cuit, mélange et laisse reposer pour qu''il l''absorbe.', 'Ajoute la maïzena délayée dans une cuillère d''eau au reste de sauce et fais épaissir 1 à 2 minutes.', 'Épluche et tranche les mangues. Sers le riz avec la mangue, nappe de sauce et parsème de sésame.']::text[], '@feedmi', 'https://www.tiktok.com/@feedmi/video/7369396522422734123', '/recettes/mango-sticky-rice.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'mango-sticky-rice');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'mango-sticky-rice' and i.nom = 'Riz gluant'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', '1 boîte', 1
from public.recettes r, public.ingredients i where r.slug = 'mango-sticky-rice' and i.nom = 'Crème de coco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'mango-sticky-rice' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'mango-sticky-rice' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', 'bien mûres', 4
from public.recettes r, public.ingredients i where r.slug = 'mango-sticky-rice' and i.nom = 'Mangue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'mango-sticky-rice' and i.nom = 'Graines de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pasteis-de-nata', 'Pastéis de nata', 'Les petits flans portugais à la pâte feuilletée croustillante et crème à la cannelle, à déguster tièdes.', 'portugaise', 'moyen', 25, 20, 12, 0.35, array['vegetarien', 'halal', 'casher']::text[], array['Roule la pâte sur elle-même pour former un boudin, puis coupe-le en 12 tronçons d''environ 1,5 cm.', 'Aplatis chaque tronçon avec les doigts pour en faire un disque et place-le dans un moule à muffins beurré, en remontant sur les bords.', 'Dans une casserole, mélange à froid le lait, le sucre et la farine, puis ajoute le bâton de cannelle.', 'Fais chauffer en remuant sans arrêt jusqu''à ce que la crème épaississe.', 'Laisse tiédir un peu, retire la cannelle et ajoute les jaunes en fouettant.', 'Remplis les moules et fais cuire 15 à 20 minutes à 200 °C, jusqu''à ce que le dessus soit bien doré.', 'Démoule et laisse refroidir 10 minutes : ils sont meilleurs tièdes.']::text[], '@aleratable', 'https://www.tiktok.com/@aleratable/video/7484898139355352342', '/recettes/pasteis-de-nata.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pasteis-de-nata');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'rouleau', 'rectangulaire, environ 250 g', 0
from public.recettes r, public.ingredients i where r.slug = 'pasteis-de-nata' and i.nom = 'Pâte feuilletée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'cl', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pasteis-de-nata' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'pièce', 'seulement les jaunes', 2
from public.recettes r, public.ingredients i where r.slug = 'pasteis-de-nata' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pasteis-de-nata' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 180, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pasteis-de-nata' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', 'pour les moules', 5
from public.recettes r, public.ingredients i where r.slug = 'pasteis-de-nata' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif', 6
from public.recettes r, public.ingredients i where r.slug = 'pasteis-de-nata' and i.nom = 'Cannelle en bâton'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('crumble-pommes-miel', 'Crumble aux pommes et au miel', 'Des pommes poêlées au miel et à la cannelle sous un crumble à l''amande, en petites portions au four ou à l''air fryer.', 'francaise', 'facile', 15, 25, 3, 0.9, array['vegetarien', 'halal', 'casher']::text[], array['Coupe les pommes en petits morceaux. Fais-les revenir 10 minutes dans une poêle avec 10 g de beurre, le miel et la cannelle.', 'Dans un saladier, mélange la farine, la poudre d''amande et le sucre roux.', 'Ajoute le beurre demi-sel en dés et frotte du bout des doigts jusqu''à obtenir un sable grossier.', 'Répartis les pommes dans 3 ramequins et recouvre de crumble.', 'Fais cuire 15 minutes à 180 °C à l''air fryer, ou 20 à 25 minutes au four, jusqu''à ce que ce soit bien doré.']::text[], '@la.cuisine.d.aline', 'https://www.tiktok.com/@la.cuisine.d.aline/video/7335511867680378145', '/recettes/crumble-pommes-miel.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'crumble-pommes-miel');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'crumble-pommes-miel' and i.nom = 'Pommes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', 'pour les pommes', 1
from public.recettes r, public.ingredients i where r.slug = 'crumble-pommes-miel' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'crumble-pommes-miel' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'crumble-pommes-miel' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'crumble-pommes-miel' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'crumble-pommes-miel' and i.nom = 'Poudre d''amande'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 70, 'g', null, 6
from public.recettes r, public.ingredients i where r.slug = 'crumble-pommes-miel' and i.nom = 'Sucre roux'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 70, 'g', 'froid, en dés', 7
from public.recettes r, public.ingredients i where r.slug = 'crumble-pommes-miel' and i.nom = 'Beurre demi-sel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pomme-facon-crumble-leger', 'Pomme façon crumble (250 kcal)', 'Un crumble express pour une personne, à l''avoine et à la compote, sans beurre, prêt en 20 minutes.', 'francaise', 'facile', 5, 18, 1, 0.7, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose', 'leger']::text[], array['Épluche la pomme, coupe-la en petits morceaux dans un petit plat allant au four et ajoute la cannelle.', 'Dans un bol, mélange les flocons d''avoine, la compote, la poudre d''amande et le sirop d''érable, avec un peu de vanille si tu veux.', 'Étale ce mélange sur les pommes.', 'Fais cuire 15 à 20 minutes à 180 °C, au four ou à l''air fryer. Attention, c''est très chaud à la sortie.']::text[], '@handy_mum', 'https://www.tiktok.com/@handy_mum/video/7459833868309351702', '/recettes/pomme-facon-crumble-leger.jpg', 'Image d''illustration générée par IA', null, 'dessert', 250, 5, 40, 7, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pomme-facon-crumble-leger');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'petite', 0
from public.recettes r, public.ingredients i where r.slug = 'pomme-facon-crumble-leger' and i.nom = 'Pommes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pomme-facon-crumble-leger' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pomme-facon-crumble-leger' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', 'sans sucre ajouté', 3
from public.recettes r, public.ingredients i where r.slug = 'pomme-facon-crumble-leger' and i.nom = 'Compote de pomme'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'pomme-facon-crumble-leger' and i.nom = 'Poudre d''amande'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pomme-facon-crumble-leger' and i.nom = 'Sirop d''érable'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif', 6
from public.recettes r, public.ingredients i where r.slug = 'pomme-facon-crumble-leger' and i.nom = 'Extrait de vanille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('riz-au-lait-amande', 'Riz au lait d''amande', 'Un riz au lait crémeux à la vanille, fait avec du lait d''amande : parfait sans lactose.', 'francaise', 'facile', 5, 40, 6, 0.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Verse le lait d''amande dans une casserole avec le sucre. Fends la gousse de vanille, gratte les graines et ajoute-les avec la gousse.', 'Porte à frémissement, puis ajoute le riz.', 'Laisse cuire 30 à 40 minutes à feu très doux, en remuant souvent pour que le riz n''accroche pas.', 'Quand la texture est bien crémeuse, verse dans un saladier et retire la gousse.', 'Pour plus de gourmandise (si tu tolères le lactose), ajoute une cuillère de crème fraîche quand le riz est tiède.']::text[], '@nicook_off', 'https://www.tiktok.com/@nicook_off/video/7283541803343613217', '/recettes/riz-au-lait-amande.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'riz-au-lait-amande');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 125, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'riz-au-lait-amande' and i.nom = 'Riz rond'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 75, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'riz-au-lait-amande' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'l', null, 2
from public.recettes r, public.ingredients i where r.slug = 'riz-au-lait-amande' and i.nom = 'Lait d''amande'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'riz-au-lait-amande' and i.nom = 'Gousse de vanille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'facultatif, pas si sans lactose', 4
from public.recettes r, public.ingredients i where r.slug = 'riz-au-lait-amande' and i.nom = 'Crème fraîche épaisse'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('panna-cotta', 'Panna cotta', 'La crème italienne prise à la gélatine, à garnir de fruits rouges, de chocolat fondu ou d''un trait de café.', 'italienne', 'facile', 10, 5, 6, 0.8, array['sans_gluten', 'halal', 'casher']::text[], array['Fais ramollir la gélatine dans un bol d''eau froide.', 'Dans une casserole, chauffe la crème avec le sucre et le sucre vanillé en remuant.', 'Juste avant l''ébullition, retire du feu. Essore la gélatine et ajoute-la en mélangeant bien.', 'Verse dans des verres et laisse prendre au frigo au moins 4 h.', 'Au moment de servir, garnis de fraises coupées mélangées avec un peu de sucre et de jus de citron (ou de chocolat fondu, ou de café).', 'La gélatine est d''origine animale (souvent porc) : il existe de l''agar-agar pour une version végétarienne.']::text[], '@fattoincasadabenedetta', 'https://www.tiktok.com/@fattoincasadabenedetta/video/7367972003841576224', '/recettes/panna-cotta.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[{"remplace":"Gélatine en feuilles","par":"Agar-agar (2 g suffisent)","regimes":["halal","casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'panna-cotta');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'cl', 'entière', 0
from public.recettes r, public.ingredients i where r.slug = 'panna-cotta' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'g', '3 feuilles environ', 1
from public.recettes r, public.ingredients i where r.slug = 'panna-cotta' and i.nom = 'Gélatine en feuilles'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'panna-cotta' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 3
from public.recettes r, public.ingredients i where r.slug = 'panna-cotta' and i.nom = 'Sucre vanillé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'ou d''autres fruits, pour servir', 4
from public.recettes r, public.ingredients i where r.slug = 'panna-cotta' and i.nom = 'Fraises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', 'pour les fraises', 5
from public.recettes r, public.ingredients i where r.slug = 'panna-cotta' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('mochi-mangue-feuille-riz', 'Mochi mangue express', 'L''astuce des mochis à la feuille de riz : une bouchée moelleuse garnie de crème et de mangue, en 5 minutes plus un passage au congélateur.', 'japonaise', 'facile', 5, 0, 4, 0.7, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Coupe la mangue en petits cubes.', 'Trempe une galette de riz quelques secondes dans de l''eau tiède pour la ramollir et pose-la à plat.', 'Dépose au centre un peu de chantilly et quelques cubes de mangue.', 'Replie la galette par-dessus en rentrant les côtés, et coupe l''excédent de feuille.', 'Place 15 minutes au congélateur, jusqu''à ce que ce soit ferme. Saupoudre d''un peu de maïzena ou de sucre glace si tu veux.']::text[], '@subtleasian.baking', 'https://www.tiktok.com/@subtleasian.baking/video/7225803899381337387', '/recettes/mochi-mangue-feuille-riz.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'mochi-mangue-feuille-riz');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'mochi-mangue-feuille-riz' and i.nom = 'Galettes de riz'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'ou une crème végétale pour une version vegan', 1
from public.recettes r, public.ingredients i where r.slug = 'mochi-mangue-feuille-riz' and i.nom = 'Crème chantilly en bombe'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'mochi-mangue-feuille-riz' and i.nom = 'Mangue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif, pour saupoudrer', 3
from public.recettes r, public.ingredients i where r.slug = 'mochi-mangue-feuille-riz' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('lassi-mangue', 'Lassi à la mangue', 'La boisson indienne fraîche et onctueuse : mangue, yaourt, lait et un peu de miel mixés avec des glaçons.', 'indienne', 'facile', 10, 0, 3, 1.2, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Coupe la mangue en cubes et récupère la chair.', 'Mets-la dans le blender avec le yaourt, le lait, le miel, le jus du demi citron vert et quelques glaçons.', 'Mixe 30 à 45 secondes jusqu''à ce que ce soit bien lisse.', 'Mets des glaçons et quelques feuilles de menthe froissées dans les verres, verse le lassi et mélange.']::text[], '@mealswithmax', 'https://www.tiktok.com/@mealswithmax/video/7525492682945203478', '/recettes/lassi-mangue.jpg', 'Image d''illustration générée par IA', null, 'boisson', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'lassi-mangue');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'lassi-mangue' and i.nom = 'Mangue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'lassi-mangue' and i.nom = 'Yaourt nature'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'cl', null, 2
from public.recettes r, public.ingredients i where r.slug = 'lassi-mangue' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'moins si la mangue est très sucrée', 3
from public.recettes r, public.ingredients i where r.slug = 'lassi-mangue' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'lassi-mangue' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'petite', 5
from public.recettes r, public.ingredients i where r.slug = 'lassi-mangue' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 6
from public.recettes r, public.ingredients i where r.slug = 'lassi-mangue' and i.nom = 'Glaçons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('the-a-la-menthe', 'Thé à la menthe', 'Le thé vert à la menthe façon Maghreb, avec sa mousse quand on le sert de haut.', 'maghrebine', 'facile', 5, 10, 6, 0.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Fais bouillir 1 litre d''eau. Mets le thé dans une théière, verse l''équivalent d''un verre d''eau bouillante et laisse infuser 3 minutes.', 'Verse ce premier verre dans un verre et garde-le : c''est l''essence du thé.', 'Reverse un verre d''eau bouillante sur le thé, remue et jette cette eau : ça rince le thé et enlève l''amertume.', 'Remets le premier verre dans la théière, complète d''eau bouillante sans remplir jusqu''en haut, et pose sur le feu jusqu''à ce que ça monte.', 'Éteins, ajoute le sucre, puis refais monter une fois.', 'Ajoute la menthe froissée entre tes mains, ferme et laisse infuser quelques minutes. Sers de haut pour faire de la mousse.']::text[], '@assia.cgnn', 'https://www.tiktok.com/@assia.cgnn/video/7355883088913665313', '/recettes/the-a-la-menthe.jpg', 'Image d''illustration générée par IA', null, 'boisson', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'the-a-la-menthe');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'type gunpowder', 0
from public.recettes r, public.ingredients i where r.slug = 'the-a-la-menthe' and i.nom = 'Thé vert de Chine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', 'selon tes goûts', 1
from public.recettes r, public.ingredients i where r.slug = 'the-a-la-menthe' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 2
from public.recettes r, public.ingredients i where r.slug = 'the-a-la-menthe' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('citronnade-menthe', 'Citronnade à la menthe', 'Une citronnade maison très parfumée grâce aux zestes frottés avec le sucre et la menthe.', 'francaise', 'facile', 10, 0, 6, 0.4, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Zeste les citrons en prenant seulement le jaune, pas la peau blanche qui est amère.', 'Frotte les zestes entre tes mains avec le sucre et quelques feuilles de menthe pour libérer les parfums.', 'Mets ce sucre dans une carafe et presse le jus des citrons par-dessus.', 'Ajoute des glaçons, quelques rondelles de citron vert et le reste de la menthe, puis complète avec 1,2 litre d''eau.', 'Remue, goûte et ajuste le sucre.']::text[], '@danslacuisinedejeremy', 'https://www.tiktok.com/@danslacuisinedejeremy/video/7499513756846804246', '/recettes/citronnade-menthe.jpg', 'Image d''illustration générée par IA', null, 'boisson', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'citronnade-menthe');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', 'non traités', 0
from public.recettes r, public.ingredients i where r.slug = 'citronnade-menthe' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 60, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'citronnade-menthe' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'feuille', null, 2
from public.recettes r, public.ingredients i where r.slug = 'citronnade-menthe' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'facultatif, en rondelles', 3
from public.recettes r, public.ingredients i where r.slug = 'citronnade-menthe' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'poignée', null, 4
from public.recettes r, public.ingredients i where r.slug = 'citronnade-menthe' and i.nom = 'Glaçons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('citronnade-algerienne', 'Citronnade algérienne', 'La citronnade crémeuse au lait et à la fleur d''oranger, très rafraîchissante, qu''on boit beaucoup en Algérie.', 'algerienne', 'facile', 10, 0, 8, 0.35, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Coupe les 4 citrons en morceaux, en retirant la peau de 2 d''entre eux.', 'Mixe-les avec 1,5 litre d''eau et un glaçon.', 'Filtre pour retirer la pulpe et les pépins.', 'Remets dans le blender avec le lait, la fleur d''oranger, le sucre, le sucre vanillé et la menthe, et mixe encore.', 'Sers bien frais avec des glaçons.']::text[], '@louloukitchen_', 'https://www.tiktok.com/@louloukitchen_/video/7379910533329325344', '/recettes/citronnade-algerienne.jpg', 'Image d''illustration générée par IA', null, 'boisson', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'citronnade-algerienne');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', 'bio, non traités', 0
from public.recettes r, public.ingredients i where r.slug = 'citronnade-algerienne' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'citronnade-algerienne' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 2
from public.recettes r, public.ingredients i where r.slug = 'citronnade-algerienne' and i.nom = 'Sucre vanillé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 25, 'cl', null, 3
from public.recettes r, public.ingredients i where r.slug = 'citronnade-algerienne' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'citronnade-algerienne' and i.nom = 'Eau de fleur d''oranger'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'feuille', null, 5
from public.recettes r, public.ingredients i where r.slug = 'citronnade-algerienne' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 6
from public.recettes r, public.ingredients i where r.slug = 'citronnade-algerienne' and i.nom = 'Glaçons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('the-glace-menthe-citron', 'Thé glacé menthe-citron sans sucre', 'Un thé glacé maison infusé à froid avec de la menthe et du citron, sans sucre ajouté.', 'fusion', 'facile', 5, 0, 4, 0.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose', 'leger']::text[], array['Mets les feuilles de menthe et les rondelles de citron dans une carafe ou une bouteille.', 'Remplis d''1 litre d''eau froide, ajoute le sachet de thé et remue.', 'Laisse infuser au frigo au moins 2 h, puis retire le sachet.', 'Sers avec des glaçons. Si tu le veux un peu sucré, ajoute un trait de sirop d''érable ou d''agave.']::text[], '@thebelgianblondie', 'https://www.tiktok.com/@thebelgianblondie/video/7389263814564465953', '/recettes/the-glace-menthe-citron.jpg', 'Image d''illustration générée par IA', null, 'boisson', 5, 0, 1, 0, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'the-glace-menthe-citron');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'le thé de ton choix', 0
from public.recettes r, public.ingredients i where r.slug = 'the-glace-menthe-citron' and i.nom = 'Thé en sachet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 1
from public.recettes r, public.ingredients i where r.slug = 'the-glace-menthe-citron' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'en rondelles', 2
from public.recettes r, public.ingredients i where r.slug = 'the-glace-menthe-citron' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 3
from public.recettes r, public.ingredients i where r.slug = 'the-glace-menthe-citron' and i.nom = 'Glaçons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('bissap', 'Bissap (jus d''hibiscus)', 'La boisson rouge à la fleur d''hibiscus, parfumée à la menthe, à l''ananas et à la fleur d''oranger. À préparer la veille.', 'senegalaise', 'facile', 10, 30, 12, 0.4, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Rince les fleurs d''hibiscus à l''eau froide.', 'Fais bouillir 3 litres d''eau, ajoute les fleurs et la menthe, et laisse bouillir 30 minutes.', 'Filtre, puis ajoute le sucre et mélange pour le faire fondre.', 'Ajoute la vanille, la fleur d''oranger et le jus d''ananas.', 'Mets en bouteilles et laisse au frais toute une nuit : il se boit bien froid.']::text[], '@bypam__', 'https://www.tiktok.com/@bypam__/video/7353638325393132833', '/recettes/bissap.jpg', 'Image d''illustration générée par IA', null, 'boisson', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'bissap');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'bissap' and i.nom = 'Fleurs d''hibiscus séchées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 1
from public.recettes r, public.ingredients i where r.slug = 'bissap' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'bissap' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'cl', null, 3
from public.recettes r, public.ingredients i where r.slug = 'bissap' and i.nom = 'Jus d''ananas'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'bissap' and i.nom = 'Extrait de vanille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'bissap' and i.nom = 'Eau de fleur d''oranger'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chai-latte-maison', 'Chaï latte maison', 'Un lait d''avoine infusé à la cannelle, à la cardamome et au clou de girofle, adouci au miel.', 'indienne', 'facile', 2, 10, 1, 0.6, array['vegetarien', 'halal', 'casher', 'sans_lactose']::text[], array['Mets le lait d''avoine dans une casserole avec les bâtons de cannelle, la cardamome, les clous de girofle et le miel.', 'Laisse infuser une dizaine de minutes à feu moyen, sans faire bouillir.', 'Verse dans une tasse en filtrant avec une petite passoire pour retirer les épices.', 'Si tu veux, ajoute un peu de lait moussé, puis saupoudre de cannelle.']::text[], '@chez_sas', 'https://www.tiktok.com/@chez_sas/video/7459045347885632790', '/recettes/chai-latte-maison.jpg', 'Image d''illustration générée par IA', null, 'boisson', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chai-latte-maison');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 25, 'cl', 'd''avoine', 0
from public.recettes r, public.ingredients i where r.slug = 'chai-latte-maison' and i.nom = 'Lait végétal'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chai-latte-maison' and i.nom = 'Cannelle en bâton'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'pièce', 'graines ou gousses', 2
from public.recettes r, public.ingredients i where r.slug = 'chai-latte-maison' and i.nom = 'Cardamome'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chai-latte-maison' and i.nom = 'Clous de girofle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chai-latte-maison' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', 'pour le dessus', 5
from public.recettes r, public.ingredients i where r.slug = 'chai-latte-maison' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('horchata', 'Horchata', 'La boisson mexicaine au riz et à la cannelle, douce et crémeuse, à préparer la veille. Délicieuse aussi avec un expresso.', 'mexicaine', 'facile', 10, 0, 8, 0.5, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Mets le riz et les bâtons de cannelle dans un grand récipient avec 1 litre d''eau, couvre et laisse tremper au frigo toute une nuit.', 'Le lendemain, mixe le tout jusqu''à ce que ce soit très fin, puis filtre.', 'Ajoute le lait concentré sucré et le lait concentré non sucré, et mélange.', 'Sers sur des glaçons avec une pincée de cannelle, et un expresso par-dessus si tu aimes.']::text[], '@alexhomebarista', 'https://www.tiktok.com/@alexhomebarista/video/7333408611625930014', '/recettes/horchata.jpg', 'Image d''illustration générée par IA', null, 'boisson', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'horchata');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'horchata' and i.nom = 'Riz long'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'horchata' and i.nom = 'Cannelle en bâton'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'boîte', 'environ 400 g', 2
from public.recettes r, public.ingredients i where r.slug = 'horchata' and i.nom = 'Lait concentré sucré'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'boîte', 'environ 400 g', 3
from public.recettes r, public.ingredients i where r.slug = 'horchata' and i.nom = 'Lait concentré non sucré'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', 'pour le dessus', 4
from public.recettes r, public.ingredients i where r.slug = 'horchata' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('smoothie-proteine-banane-avoine', 'Smoothie protéiné banane, avoine et cacahuète', 'Un smoothie complet pour la prise de masse : banane, avoine, beurre de cacahuète et whey.', 'fusion', 'facile', 5, 0, 1, 1.5, array['vegetarien', 'halal', 'prise_de_masse', 'casher']::text[], array['Mets tous les ingrédients dans le blender.', 'Mixe jusqu''à ce que ce soit bien lisse, et ajoute un peu de lait si c''est trop épais.', 'Bois tout de suite.']::text[], '@tiboinshape', 'https://www.tiktok.com/@tiboinshape/video/7354389388333239584', '/recettes/smoothie-proteine-banane-avoine.jpg', 'Image d''illustration générée par IA', null, 'boisson', 460, 34, 50, 14, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'smoothie-proteine-banane-avoine');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'cl', null, 0
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-banane-avoine' and i.nom = 'Lait d''amande'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-banane-avoine' and i.nom = 'Banane'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-banane-avoine' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-banane-avoine' and i.nom = 'Flocons d''avoine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-banane-avoine' and i.nom = 'Whey'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 5
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-banane-avoine' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('smoothie-proteine-chocolat-banane', 'Smoothie protéiné chocolat-banane (25 g)', 'Un smoothie à environ 25 g de protéines au yaourt grec, à boire après le sport. Deux variantes en bonus : fraise ou mangue.', 'fusion', 'facile', 5, 0, 1, 1.4, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'prise_de_masse']::text[], array['La veille ou 15 minutes avant, laisse gonfler les graines de chia dans un peu de lait de soja.', 'Mets tous les ingrédients dans le blender et mixe jusqu''à ce que ce soit lisse.', 'Variante fraise : remplace la banane, le beurre de cacahuète et le cacao par une poignée de fraises, une cuillère de cottage cheese et une cuillère de purée de cajou.', 'Variante mangue : remplace le yaourt par 200 g de tofu soyeux, et ajoute une poignée de mangue surgelée, une poignée d''épinards et une cuillère de purée de noisette.']::text[], '@yumiaouss', 'https://www.tiktok.com/@yumiaouss/video/7493936542541516055', '/recettes/smoothie-proteine-chocolat-banane.jpg', 'Image d''illustration générée par IA', null, 'boisson', 470, 25, 50, 20, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'smoothie-proteine-chocolat-banane');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 25, 'cl', null, 0
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-chocolat-banane' and i.nom = 'Lait de soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'trempées dans un peu de lait (pudding de chia)', 1
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-chocolat-banane' and i.nom = 'Graines de chia'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-chocolat-banane' and i.nom = 'Yaourt grec'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'bien mûre', 3
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-chocolat-banane' and i.nom = 'Banane'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-chocolat-banane' and i.nom = 'Dattes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-chocolat-banane' and i.nom = 'Beurre de cacahuète'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'non sucré', 6
from public.recettes r, public.ingredients i where r.slug = 'smoothie-proteine-chocolat-banane' and i.nom = 'Cacao en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('poulet-roti-citron-ail-thym', 'Poulet rôti citron, ail et thym', 'Un poulet entier bien juteux, badigeonné d''un beurre au citron, à l''ail et au thym jusque sous la peau. Le grand classique du repas de fête.', 'francaise', 'facile', 15, 80, 6, 2.2, array['halal', 'sans_gluten', 'casher']::text[], array['Préchauffe le four à 200 °C.', 'Dans un bol, mélange le beurre mou avec le zeste d''un citron, 3 gousses d''ail râpées, le jus d''un demi-citron, l''huile d''olive, du thym effeuillé, du sel et du poivre.', 'Étale ce beurre partout sur le poulet, et aussi sous la peau en la décollant doucement avec les doigts.', 'Glisse à l''intérieur du poulet un demi-citron, 2 gousses d''ail, une échalote et quelques branches de thym.', 'Mets les autres échalotes au fond du plat, verse un verre d''eau et couvre le poulet d''une feuille de papier cuisson.', 'Fais cuire 1 h à 200 °C, puis retire le papier et laisse dorer encore 20 minutes en l''arrosant avec le jus.']::text[], '@lesgourmandisesdeloubna', 'https://www.tiktok.com/@lesgourmandisesdeloubna/video/7303212582096145696', '/recettes/poulet-roti-citron-ail-thym.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'poulet-roti-citron-ail-thym');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'fermier, environ 1,5 kg', 0
from public.recettes r, public.ingredients i where r.slug = 'poulet-roti-citron-ail-thym' and i.nom = 'Poulet entier'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', 'mou', 1
from public.recettes r, public.ingredients i where r.slug = 'poulet-roti-citron-ail-thym' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1.5, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'poulet-roti-citron-ail-thym' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'poulet-roti-citron-ail-thym' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'poulet-roti-citron-ail-thym' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', 'petite', 5
from public.recettes r, public.ingredients i where r.slug = 'poulet-roti-citron-ail-thym' and i.nom = 'Thym frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'poulet-roti-citron-ail-thym' and i.nom = 'Échalote'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('filet-mignon-porc-moutarde', 'Filet mignon à la moutarde', 'Un filet mignon tendre, cuit avec des oignons et nappé d''une sauce crème-moutarde. Simple et chic pour recevoir, d''après une recette de Cyril Lignac.', 'francaise', 'facile', 10, 25, 4, 2.5, array['sans_gluten']::text[], array['Sale et poivre le filet mignon des deux côtés. Émince l''oignon.', 'Fais chauffer l''huile dans une cocotte à feu vif et fais revenir l''oignon en remuant.', 'Ajoute la viande et fais-la dorer de tous les côtés à feu doux.', 'Verse un petit fond d''eau, couvre et laisse cuire 10 minutes de chaque côté.', 'Sors la viande. Ajoute la moutarde et la crème aux oignons et mélange.', 'Coupe le filet en tranches, remets-les dans la sauce pour bien les enrober, et sers avec des pommes de terre sautées ou du riz.']::text[], '@lecoindenanou', 'https://www.tiktok.com/@lecoindenanou/video/7425725258688154912', '/recettes/filet-mignon-porc-moutarde.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Filet mignon de porc","par":"Filet de dinde","regimes":["halal"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'filet-mignon-porc-moutarde');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'environ 500 g', 0
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-porc-moutarde' and i.nom = 'Filet mignon de porc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-porc-moutarde' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-porc-moutarde' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-porc-moutarde' and i.nom = 'Moutarde'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-porc-moutarde' and i.nom = 'Crème fraîche épaisse'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 800, 'g', 'pour accompagner, sautées à la poêle', 5
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-porc-moutarde' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('filet-mignon-croute-feuilletee', 'Filet mignon et champignons en croûte', 'Un filet mignon doré, enrobé de moutarde, d''oignons et de champignons, puis enfermé dans une pâte feuilletée. Effet garanti sur la table de Noël.', 'francaise', 'moyen', 30, 35, 6, 2.3, '{}'::text[], array['Retire le gras et les nerfs du filet mignon, puis fais-le dorer sur toutes ses faces dans l''huile de tournesol. Laisse refroidir.', 'Émince l''oignon et les champignons, fais-les revenir quelques minutes à l''huile d''olive, sale, poivre et laisse refroidir.', 'Déroule la pâte. Mets la moitié des champignons au centre, pose le filet dessus et badigeonne-le de moutarde.', 'Recouvre avec le reste des champignons, saupoudre de comté, puis referme la pâte bien serrée autour de la viande.', 'Dore au jaune d''œuf battu et fais cuire 30 à 35 minutes à 180 °C.', 'Pour la sauce, verse 10 cl d''eau et le fond de veau dans la poêle de cuisson de la viande et fais réduire quelques minutes en grattant les sucs.']::text[], '@lacuisinedegarance', 'https://www.tiktok.com/@lacuisinedegarance/video/7436451882169584928', '/recettes/filet-mignon-croute-feuilletee.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Filet mignon de porc","par":"Filet de dinde","regimes":["halal"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'filet-mignon-croute-feuilletee');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'rouleau', 'pur beurre', 0
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Pâte feuilletée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 650, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Filet mignon de porc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 8, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Champignons de Paris'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'forte', 4
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Moutarde'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 5
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Comté râpé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'pour dorer', 6
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 8
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'pour la sauce', 9
from public.recettes r, public.ingredients i where r.slug = 'filet-mignon-croute-feuilletee' and i.nom = 'Fond de veau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('parmentier-canard-patate-douce', 'Parmentier de canard à la patate douce', 'Du confit de canard effiloché au miel et au cumin, entre deux couches d''écrasé de patate douce, gratiné à la chapelure.', 'francaise', 'facile', 25, 40, 6, 3.5, array['halal', 'casher']::text[], array['Épluche les patates douces, fais-les cuire à la vapeur puis écrase-les à la fourchette ou au presse-purée.', 'Ouvre les boîtes de confit, retire la graisse (garde-la dans un bocal) et effiloche la viande en retirant la peau et les os.', 'Dans une poêle, chauffe 2 cuillères à café de graisse de canard, ajoute la viande, le miel, le persil, le cumin, du sel et du poivre. Fais revenir 5 minutes à feu moyen.', 'Graisse un plat à gratin, étale la moitié de l''écrasé, répartis la viande puis recouvre du reste de patate douce.', 'Saupoudre de chapelure et passe 15 minutes sous le gril du four à 220 °C.']::text[], '@matribu.etmoi', 'https://www.tiktok.com/@matribu.etmoi/video/7318010684082572576', '/recettes/parmentier-canard-patate-douce.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'parmentier-canard-patate-douce');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'kg', null, 0
from public.recettes r, public.ingredients i where r.slug = 'parmentier-canard-patate-douce' and i.nom = 'Patate douce'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 7, 'pièce', 'en conserve', 1
from public.recettes r, public.ingredients i where r.slug = 'parmentier-canard-patate-douce' and i.nom = 'Cuisses de canard confites'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 2
from public.recettes r, public.ingredients i where r.slug = 'parmentier-canard-patate-douce' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', 'haché', 3
from public.recettes r, public.ingredients i where r.slug = 'parmentier-canard-patate-douce' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'parmentier-canard-patate-douce' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'parmentier-canard-patate-douce' and i.nom = 'Chapelure'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('wellington-vegetal', 'Wellington végétal de Noël', 'Un rôti végétal aux champignons, pois chiches, betterave et noix, en croûte feuilletée. Économique, gourmand et 100 % végétal.', 'francaise', 'moyen', 40, 40, 6, 1.5, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Hache finement les champignons, les carottes, le céleri, l''oignon et l''ail, puis fais-les revenir à la poêle jusqu''à ce que l''eau des champignons s''évapore.', 'Écrase les pois chiches et râpe la betterave. Mélange-les aux légumes avec les noix, la maïzena, le concentré de tomate, les graines de lin, la chapelure, les herbes, le paprika, du sel et du poivre.', 'Laisse tiédir, puis forme un gros boudin bien serré avec cette farce.', 'Pose-le sur une pâte feuilletée, referme la pâte et soude les bords. Décore avec des formes découpées dans la deuxième pâte.', 'Mélange la margarine fondue, le lait de soja et le curcuma, et badigeonne la pâte.', 'Fais cuire 30 à 40 minutes à 180 °C, jusqu''à ce que la pâte soit bien dorée. Sers avec des pommes de terre rôties et des petits pois.']::text[], '@thecheftomy', 'https://www.tiktok.com/@thecheftomy/video/7174808612504653062', '/recettes/wellington-vegetal.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'wellington-vegetal');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'rouleau', 'vegan, la 2e pour le décor', 0
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Pâte feuilletée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Champignons de Paris'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'branche', null, 3
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Céleri'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Oignon rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 5
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'égouttés', 6
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Pois chiches en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Betterave cuite'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', 'concassés', 8
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Cerneaux de noix'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 10
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 11
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Graines de lin moulues'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 12
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Chapelure'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'ou thym, sauge, romarin', 13
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Herbes de Provence'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 14
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', 'pour la dorure', 15
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Margarine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'pour la dorure', 16
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Lait de soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'c. à café', 'pour la dorure', 17
from public.recettes r, public.ingredients i where r.slug = 'wellington-vegetal' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('wellington-lentilles-chataignes', 'Wellington de lentilles et châtaignes', 'Une farce de lentilles, champignons et châtaignes aux herbes, enfermée entre deux pâtes feuilletées. Le plat de fête végétal le plus simple.', 'britannique', 'moyen', 25, 30, 8, 1.3, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Hache finement les champignons et les châtaignes et fais-les revenir quelques minutes dans l''huile d''olive avec la sauce soja.', 'Ajoute l''ail écrasé, la moutarde, le bouillon émietté, le concentré de tomate, les lentilles, le romarin et le thym hachés. Laisse cuire 5 minutes en remuant.', 'Laisse refroidir la farce 10 minutes, pendant que tu étales une pâte feuilletée sur une plaque.', 'Dépose la farce au centre en formant un long pavé, puis recouvre avec la deuxième pâte et appuie pour bien épouser la forme.', 'Coupe l''excédent tout autour et soude les bords avec une fourchette mouillée. Décore avec les chutes de pâte et badigeonne d''huile d''olive.', 'Fais cuire 20 minutes à 200 °C, jusqu''à ce que ce soit bien doré.']::text[], '@healthylivingjames', 'https://www.tiktok.com/@healthylivingjames/video/7176309903991115013', '/recettes/wellington-lentilles-chataignes.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'wellington-lentilles-chataignes');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 0
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Champignons de Paris'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Marrons cuits'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 4
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'de Dijon', 5
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Moutarde'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'cube', 'émietté', 6
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Bouillon de légumes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Concentré de tomate'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'boîte', 'égouttées', 8
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Lentilles en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'branche', null, 9
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Romarin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'branche', null, 10
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Thym frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'rouleau', 'vérifie qu''elle est sans beurre pour la version vegan', 11
from public.recettes r, public.ingredients i where r.slug = 'wellington-lentilles-chataignes' and i.nom = 'Pâte feuilletée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('gratin-dauphinois', 'Gratin dauphinois', 'Le vrai gratin dauphinois : des pommes de terre fondantes cuites dans un lait-crème parfumé à l''ail, au thym et à la muscade. L''accompagnement star des fêtes.', 'francaise', 'facile', 20, 75, 6, 0.9, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Verse le lait et la crème dans une grande casserole avec 3 gousses d''ail écrasées, le thym, le laurier, le genièvre, la muscade, du sel et du poivre.', 'Épluche les pommes de terre et coupe-les en fines rondelles (3 mm environ). Ne les rince pas : leur amidon va épaissir la sauce.', 'Plonge les rondelles dans le lait et laisse cuire 10 à 15 minutes à petit feu en remuant doucement.', 'Frotte un plat à gratin avec la dernière gousse d''ail coupée en deux, puis beurre-le.', 'Retire le thym et le laurier, verse les pommes de terre et leur crème dans le plat et parsème de petits morceaux de beurre.', 'Fais cuire environ 1 h à 160 °C, jusqu''à ce que le dessus soit doré et que la pointe d''un couteau s''enfonce sans résistance.']::text[], '@gastronogeekofficiel', 'https://www.tiktok.com/@gastronogeekofficiel/video/7459431245953453334', '/recettes/gratin-dauphinois.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'gratin-dauphinois');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'kg', 'à chair ferme', 0
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'gousse', null, 1
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'branche', null, 2
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Thym frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'feuille', null, 3
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Laurier'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 4
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Muscade'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', 'facultatif', 5
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Baies de genièvre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'cl', 'entier', 6
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'cl', 'entière', 7
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'gratin-dauphinois' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('cabillaud-creme-citron', 'Dos de cabillaud à la crème de citron', 'Du cabillaud doré au beurre puis mijoté dans une sauce crémeuse au citron et à l''aneth. À servir avec du riz ou des pommes de terre.', 'francaise', 'facile', 10, 25, 4, 3.5, array['halal', 'casher']::text[], array['Farine légèrement les dos de cabillaud et fais-les dorer dans une poêle avec une bonne quantité de beurre. Retire-les.', 'Dans la même poêle, fais revenir l''ail haché, puis ajoute la maïzena et mélange.', 'Verse le bouillon, le jus d''un demi-citron, le curcuma, du sel et du poivre, et laisse mijoter quelques minutes.', 'Ajoute la crème et l''aneth ciselé, et laisse épaissir encore un peu.', 'Remets le cabillaud dans la sauce et laisse cuire 10 minutes à feu moyen. Décore avec des rondelles de citron.']::text[], '@manelcook', 'https://www.tiktok.com/@manelcook/video/7358868994725530912', '/recettes/cabillaud-creme-citron.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'cabillaud-creme-citron');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Dos de cabillaud'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 1
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Maïzena'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'cube', 'dilué dans un verre d''eau', 5
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Bouillon de légumes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'un demi pour le jus, le reste en rondelles', 7
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'cl', 'entière', 8
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', 'petite', 9
from public.recettes r, public.ingredients i where r.slug = 'cabillaud-creme-citron' and i.nom = 'Aneth'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('saumon-papillote-poireaux-carottes', 'Saumon en papillote, poireaux et carottes', 'Des pavés de saumon cuits en papillote sur un lit de poireaux et de carottes, avec olives et citron. Léger, simple et élégant.', 'francaise', 'facile', 15, 25, 4, 3.2, array['halal', 'casher', 'sans_gluten', 'leger']::text[], array['Émince le poireau très finement et fais-le revenir dans une poêle avec un filet d''huile.', 'Coupe les carottes en fins bâtonnets et ajoute-les au poireau. Sale, poivre, ajoute un peu d''eau, couvre et laisse cuire 10 minutes.', 'Répartis ces légumes dans 4 papillotes (papier cuisson ou silicone).', 'Pose un pavé de saumon sur chaque lit de légumes, ajoute quelques olives, une rondelle de citron et un peu de crème si tu veux. Sale et poivre.', 'Ferme les papillotes et fais cuire 15 minutes environ à 200 °C.']::text[], '@1jour.1assiette', 'https://www.tiktok.com/@harmonie.cuisine/video/7213413549044026630', '/recettes/saumon-papillote-poireaux-carottes.jpg', 'Image d''illustration générée par IA', null, 'plat', 350, 27, 9, 22, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'saumon-papillote-poireaux-carottes');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'saumon-papillote-poireaux-carottes' and i.nom = 'Pavé de saumon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'gros', 1
from public.recettes r, public.ingredients i where r.slug = 'saumon-papillote-poireaux-carottes' and i.nom = 'Poireau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'saumon-papillote-poireaux-carottes' and i.nom = 'Carotte'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'pièce', 'ou vertes', 3
from public.recettes r, public.ingredients i where r.slug = 'saumon-papillote-poireaux-carottes' and i.nom = 'Olives noires'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'en rondelles', 4
from public.recettes r, public.ingredients i where r.slug = 'saumon-papillote-poireaux-carottes' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', 'facultatif', 5
from public.recettes r, public.ingredients i where r.slug = 'saumon-papillote-poireaux-carottes' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('saumon-gravlax-betterave', 'Saumon gravlax à la betterave', 'Un saumon mariné 24 h dans le sel, le sucre et la betterave, qui prend une jolie couleur rose. Servi en fines tranches avec une crème au citron. À préparer la veille.', 'scandinave', 'moyen', 25, 0, 8, 2.8, array['halal', 'casher', 'sans_gluten']::text[], array['Retire la peau du saumon si besoin.', 'Mélange la betterave râpée, les trois quarts de l''aneth haché, le zeste d''un citron vert et d''un citron jaune, le raifort, la moitié des baies roses, le gros sel et le sucre.', 'Recouvre entièrement le saumon de ce mélange, emballe-le serré dans du film alimentaire et laisse-le 24 h au frigo.', 'Pour la crème, mélange le mascarpone, la crème fraîche, le zeste du deuxième citron vert et du deuxième citron jaune, le jus d''un citron, le reste des baies roses et de l''aneth, du sel et du poivre.', 'Rince le saumon à l''eau froide pour enlever le sel, sèche-le, puis coupe-le en tranches très fines.', 'Sers les tranches avec la crème au citron. Comme le saumon reste cru, prends un poisson très frais ou déjà congelé, et évite pour les femmes enceintes.']::text[], '@_toscanelucas', 'https://www.tiktok.com/@_toscanelucas/video/7304178162638851361', '/recettes/saumon-gravlax-betterave.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'saumon-gravlax-betterave');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'sans peau, environ 800 g, très frais', 0
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Filet de saumon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Betterave crue'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'botte', null, 2
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Aneth'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Citron vert'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 4
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Raifort'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Baies roses'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 7
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Gros sel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 75, 'g', null, 8
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 9
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Crème fraîche épaisse'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 10
from public.recettes r, public.ingredients i where r.slug = 'saumon-gravlax-betterave' and i.nom = 'Mascarpone'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('veloute-chataignes', 'Velouté de châtaignes', 'Un velouté doux et réconfortant aux châtaignes, relevé de noisettes grillées. L''entrée parfaite du repas de fête.', 'francaise', 'facile', 10, 35, 4, 1.6, array['halal', 'sans_gluten']::text[], array['Coupe grossièrement l''échalote, l''oignon et l''ail, puis fais-les suer dans l''huile et le beurre avec une pincée de sel.', 'Ajoute les châtaignes et le bouillon émietté et fais-les griller légèrement quelques minutes.', 'Couvre d''eau en dépassant un peu, ajoute le laurier et laisse cuire 30 minutes à feu moyen-doux, à couvert.', 'Retire le laurier et mixe, avec un peu de crème si tu veux plus de gourmandise. Rectifie le sel et le poivre.', 'Fais griller les noisettes à sec dans une poêle quelques minutes, concasse-les et parsème-les sur le velouté avec un filet d''huile d''olive.']::text[], '@leo.bergine', 'https://www.tiktok.com/@leo.bergine/video/7441251552779652385', '/recettes/veloute-chataignes.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Bouillon de volaille","par":"Bouillon de légumes","regimes":["vegetarien","casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'veloute-chataignes');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', 'en bocal ou en conserve', 0
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Marrons cuits'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Échalote'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'feuille', null, 6
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Laurier'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'cube', null, 7
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Bouillon de volaille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'cl', 'facultatif', 8
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'pour servir', 9
from public.recettes r, public.ingredients i where r.slug = 'veloute-chataignes' and i.nom = 'Noisettes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('verrines-saumon-fume-concombre', 'Verrines saumon fumé et concombre', 'Des verrines fraîches qui alternent crème au concombre et à l''aneth et petits dés de saumon fumé. Une entrée de fête légère et rapide.', 'francaise', 'facile', 15, 0, 4, 1.5, array['halal', 'casher', 'sans_gluten', 'leger']::text[], array['Épluche le concombre et coupe-le en tout petits dés. Coupe le saumon fumé en petits morceaux.', 'Mélange le fromage blanc avec les dés de concombre, l''aneth, du sel et du poivre.', 'Mets cette crème dans une poche à douille ou un sac congélation coupé au bout, c''est plus pratique.', 'Dans chaque verrine, mets une couche de crème au concombre, tapote, ajoute du saumon, remets de la crème et termine par du saumon.', 'Garde au frais jusqu''au moment de servir.']::text[], '@lachoufamily', 'https://www.tiktok.com/@lachoufamily/video/7314381899852565792', '/recettes/verrines-saumon-fume-concombre.jpg', 'Image d''illustration générée par IA', null, 'plat', 110, 10, 3, 6, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'verrines-saumon-fume-concombre');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'verrines-saumon-fume-concombre' and i.nom = 'Concombre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'tranche', 'environ 100 g', 1
from public.recettes r, public.ingredients i where r.slug = 'verrines-saumon-fume-concombre' and i.nom = 'Saumon fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'verrines-saumon-fume-concombre' and i.nom = 'Fromage blanc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'ou de la ciboulette', 3
from public.recettes r, public.ingredients i where r.slug = 'verrines-saumon-fume-concombre' and i.nom = 'Aneth'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('sapin-feuillete-deux-pestos', 'Sapin feuilleté aux deux pestos', 'Un sapin en pâte feuilletée à partager à l''apéro, garni de pesto vert et de pesto rouge, avec des branches torsadées. 100 % végétal.', 'francaise', 'facile', 15, 30, 8, 0.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Déroule une pâte feuilletée sur une plaque. Étale du pesto vert sur la moitié gauche et du pesto rouge sur la moitié droite.', 'Pose la deuxième pâte par-dessus, retire le papier cuisson du dessus et découpe une grande forme de sapin.', 'En laissant le tronc central et la pointe intacts, coupe des bandes d''environ 2 cm de chaque côté, puis torsade chaque bande sur elle-même.', 'Préchauffe le four à 180 °C. Mélange la crème de soja et l''huile, et badigeonne le sapin avec cette dorure.', 'Parsème de sésame et fais cuire 25 à 30 minutes en surveillant. Laisse tiédir 10 minutes avant de partager.']::text[], '@le.renard.et.les.raisins', 'https://www.tiktok.com/@le.renard.et.les.raisins/video/7308815209559330080', '/recettes/sapin-feuillete-deux-pestos.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'sapin-feuillete-deux-pestos');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'rouleau', 'rectangulaire, vegan (souvent les premiers prix)', 0
from public.recettes r, public.ingredients i where r.slug = 'sapin-feuillete-deux-pestos' and i.nom = 'Pâte feuilletée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pot', 'vert, vegan', 1
from public.recettes r, public.ingredients i where r.slug = 'sapin-feuillete-deux-pestos' and i.nom = 'Pesto'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pot', 'vegan', 2
from public.recettes r, public.ingredients i where r.slug = 'sapin-feuillete-deux-pestos' and i.nom = 'Pesto rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'sapin-feuillete-deux-pestos' and i.nom = 'Crème de soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'sapin-feuillete-deux-pestos' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'facultatif', 5
from public.recettes r, public.ingredients i where r.slug = 'sapin-feuillete-deux-pestos' and i.nom = 'Graines de sésame'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('toasts-crevettes-caramelisees', 'Toasts crevettes caramélisées et fromage aux herbes', 'De petites bouchées d''apéritif façon religieuses : pain de mie doré, crème au fromage ail et fines herbes, crevettes caramélisées au soja.', 'francaise', 'facile', 20, 15, 4, 1.8, array['halal']::text[], array['Découpe des ronds de tailles différentes dans le pain de mie avec des emporte-pièces ou un verre.', 'Fais-les dorer des deux côtés dans une poêle avec un peu d''huile, une dizaine de minutes en tout.', 'Dans la même poêle, fais caraméliser les crevettes 5 minutes avec le beurre et la sauce soja sucrée.', 'Mélange le fromage avec la crème jusqu''à ce que ce soit lisse.', 'Monte les bouchées : un grand rond, un peu de crème, un petit rond, encore de la crème, et une crevette sur le dessus. Elles se gardent quelques heures au frais.']::text[], '@charlie.ma.vie', 'https://www.tiktok.com/@charlie.ma.vie/video/7441604653466373409', '/recettes/toasts-crevettes-caramelisees.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'toasts-crevettes-caramelisees');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'tranche', null, 0
from public.recettes r, public.ingredients i where r.slug = 'toasts-crevettes-caramelisees' and i.nom = 'Pain de mie'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', 'décortiquées', 1
from public.recettes r, public.ingredients i where r.slug = 'toasts-crevettes-caramelisees' and i.nom = 'Crevettes cuites'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'toasts-crevettes-caramelisees' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'toasts-crevettes-caramelisees' and i.nom = 'Sauce soja sucrée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'type Boursin', 4
from public.recettes r, public.ingredients i where r.slug = 'toasts-crevettes-caramelisees' and i.nom = 'Fromage ail et fines herbes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'cl', null, 5
from public.recettes r, public.ingredients i where r.slug = 'toasts-crevettes-caramelisees' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'toasts-crevettes-caramelisees' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pernil-epaule-porc-rotie', 'Pernil (épaule de porc rôtie)', 'L''épaule de porc rôtie de Porto Rico, marinée à l''ail et aux épices, à la viande fondante et à la peau croustillante. Les quantités de la marinade sont estimées.', 'portoricaine', 'moyen', 30, 300, 10, 2, array['sans_gluten', 'sans_lactose']::text[], array['Rince la viande au vinaigre puis à l''eau claire, et sèche-la.', 'Avec un couteau bien aiguisé, décolle doucement la peau en la laissant attachée d''un côté, puis fais 6 à 8 trous profonds dans la viande, dessus et dessous.', 'Écrase l''ail et mélange-le avec l''huile, le sofrito, l''origan, le cumin, le paprika, le poivre et 2 cuillères à café de sel.', 'Fais pénétrer la marinade dans les trous, sous la peau et tout autour, sans oublier le dessous. Laisse mariner une nuit au frigo.', 'Fais rôtir à couvert environ 4 à 5 h à 160 °C, jusqu''à ce que la viande se détache à la fourchette.', 'Découvre et passe 20 à 30 minutes à 220 °C pour que la peau devienne bien croustillante. Laisse reposer avant de découper.']::text[], '@themoodyfoody', 'https://www.tiktok.com/@themoodyfoody/video/7310366017169984811', '/recettes/pernil-epaule-porc-rotie.jpg', 'Image d''illustration générée par IA', null, 'plat', null, null, null, null, true, '[{"remplace":"Épaule de porc","par":"Épaule d''agneau","regimes":["halal","casher"]}]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pernil-epaule-porc-rotie');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'kg', 'avec la couenne', 0
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Épaule de porc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', 'pour rincer', 1
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Vinaigre blanc'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 12, 'gousse', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Huile de tournesol'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', 'ou un mélange mixé de poivron, oignon et coriandre', 4
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Sofrito'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 5
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Origan séché'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 7
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Paprika'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 8
from public.recettes r, public.ingredients i where r.slug = 'pernil-epaule-porc-rotie' and i.nom = 'Poivre noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('buche-tiramisu-sans-cuisson', 'Bûche façon tiramisu sans cuisson', 'Une bûche de Noël sans four : biscuits imbibés de café roulés avec une chantilly au mascarpone, cacao et framboises sur le dessus.', 'italienne', 'facile', 30, 0, 8, 1.2, array['vegetarien', 'halal', 'casher']::text[], array['Pose une grande feuille de film alimentaire sur le plan de travail.', 'Trempe rapidement les biscuits dans le café froid et aligne-les sur le film en rectangle, côté sucré vers le haut.', 'Fouette la crème, le mascarpone, le sucre glace et la vanille jusqu''à obtenir une chantilly ferme.', 'Étale une couche de pâte à tartiner puis une bonne partie de la chantilly sur les biscuits, en gardant un peu de crème pour le dessus.', 'Roule le tout bien serré à l''aide du film, comme une bûche, et laisse prendre au moins 4 h au frigo.', 'Retire le film, recouvre du reste de chantilly, saupoudre de cacao et décore de framboises et de menthe.']::text[], '@habiba_cooks', 'https://www.tiktok.com/@habiba_cooks/video/7178922216380173573', '/recettes/buche-tiramisu-sans-cuisson.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'buche-tiramisu-sans-cuisson');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 24, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Biscuits à la cuillère'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'verre', 'froid', 1
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Café'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'cl', 'entière, au moins 30 % de matière grasse, bien froide', 2
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 3
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Mascarpone'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Sucre glace'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Extrait de vanille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 6
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Pâte à tartiner'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 7
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Framboises'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', 'non sucré', 8
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Cacao en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'feuille', 'pour décorer', 9
from public.recettes r, public.ingredients i where r.slug = 'buche-tiramisu-sans-cuisson' and i.nom = 'Menthe fraîche'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('buche-creme-marrons-poire', 'Bûche crème de marrons et poire', 'Un biscuit roulé au cacao garni d''une crème mascarpone-marrons et de petits dés de poire. Moins sucrée qu''une bûche du commerce.', 'francaise', 'moyen', 30, 12, 8, 0.9, array['vegetarien', 'halal', 'casher']::text[], array['Sépare les blancs des jaunes. Monte les blancs en neige avec une pincée de sel.', 'Fouette les jaunes avec le sucre jusqu''à ce que le mélange blanchisse, puis incorpore délicatement les blancs.', 'Ajoute la farine et le cacao mélangés, toujours délicatement.', 'Étale la pâte en grand rectangle sur une plaque recouverte de papier cuisson et fais cuire 12 minutes à 180 °C.', 'À la sortie du four, retourne le biscuit sur un torchon humide, retire le papier et roule-le serré dans le torchon. Laisse refroidir.', 'Mélange le mascarpone, la crème de marrons, la poire en petits cubes et quelques brisures de marrons.', 'Déroule le biscuit, étale la crème, roule à nouveau et garde au frais dans du film jusqu''au moment de servir.']::text[], '@guillauminetherond', 'https://www.tiktok.com/@guillauminetherond/video/7449421051701873942', '/recettes/buche-creme-marrons-poire.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'buche-creme-marrons-poire');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'buche-creme-marrons-poire' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'buche-creme-marrons-poire' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 120, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'buche-creme-marrons-poire' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', 'non sucré', 3
from public.recettes r, public.ingredients i where r.slug = 'buche-creme-marrons-poire' and i.nom = 'Cacao en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'buche-creme-marrons-poire' and i.nom = 'Mascarpone'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'buche-creme-marrons-poire' and i.nom = 'Crème de marrons'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 6
from public.recettes r, public.ingredients i where r.slug = 'buche-creme-marrons-poire' and i.nom = 'Poire'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', 'facultatif, en brisures', 7
from public.recettes r, public.ingredients i where r.slug = 'buche-creme-marrons-poire' and i.nom = 'Marrons cuits'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('truffes-chocolat', 'Truffes au chocolat', 'Des truffes fondantes en 3 ingrédients, roulées dans le cacao. Parfaites à offrir, d''après une recette de Cyril Lignac.', 'francaise', 'facile', 20, 5, 8, 0.6, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Casse le chocolat en petits morceaux et fais-le fondre au bain-marie.', 'Porte la crème à ébullition, puis verse-la en 3 fois sur le chocolat en mélangeant bien entre chaque ajout pour obtenir une ganache lisse et brillante.', 'Ajoute le beurre et mélange jusqu''à ce qu''il soit fondu.', 'Couvre de film et laisse durcir quelques heures au frigo.', 'Prélève des petites boules à la cuillère (de la taille d''une noix), roule-les rapidement entre tes mains puis dans le cacao. Ça donne environ 16 truffes.']::text[], '@nourazcake', 'https://www.tiktok.com/@nourazcake/video/7580704861877177602', '/recettes/truffes-chocolat.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'truffes-chocolat');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'truffes-chocolat' and i.nom = 'Chocolat noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 10, 'cl', null, 1
from public.recettes r, public.ingredients i where r.slug = 'truffes-chocolat' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 20, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'truffes-chocolat' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', 'non sucré, pour enrober', 3
from public.recettes r, public.ingredients i where r.slug = 'truffes-chocolat' and i.nom = 'Cacao en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('sables-de-noel', 'Sablés de Noël', 'Une recette de famille de sablés tout simples : farine, beurre, sucre, et un peu de jaune d''œuf pour dorer. On les découpe en étoiles ou en sapins.', 'francaise', 'facile', 20, 10, 10, 0.25, array['vegetarien', 'halal', 'casher']::text[], array['Dans un saladier, mélange la farine et le beurre mou, puis ajoute le sucre et un tout petit fond d''eau tiède : la pâte forme une boule.', 'Étale la pâte, pas trop finement pour avoir des sablés bien épais.', 'Découpe les sablés avec des emporte-pièces ou un verre et pose-les sur une plaque avec du papier cuisson.', 'Badigeonne-les de jaune d''œuf battu.', 'Fais cuire 10 minutes à 180 °C pour des sablés bien blancs, ou quelques minutes de plus si tu les aimes dorés. Ça en fait une vingtaine.']::text[], '@valinfood', 'https://www.tiktok.com/@valinfood/video/7308309574518410528', '/recettes/sables-de-noel.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'sables-de-noel');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'sables-de-noel' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', 'à température ambiante', 1
from public.recettes r, public.ingredients i where r.slug = 'sables-de-noel' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'sables-de-noel' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'seulement le jaune, pour dorer', 3
from public.recettes r, public.ingredients i where r.slug = 'sables-de-noel' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('rochers-coco', 'Rochers coco', 'Des rochers à la noix de coco moelleux dedans et dorés dehors, en 4 ingrédients. Parfaits pour utiliser les blancs d''œufs.', 'francaise', 'facile', 10, 15, 6, 0.4, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Sépare les blancs des jaunes (garde les jaunes pour une autre recette).', 'Mélange les blancs avec la noix de coco, le sucre et le sucre vanillé à la spatule.', 'Sur une plaque recouverte de papier cuisson, forme des petits tas avec les mains : en pyramide, en boule, comme tu veux.', 'Fais cuire 15 minutes à 170 °C et laisse refroidir avant de les décoller.']::text[], '@clement_food', 'https://www.tiktok.com/@clement_food/video/7238632566335524122', '/recettes/rochers-coco.jpg', 'Image d''illustration générée par IA', null, 'dessert', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'rochers-coco');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', 'seulement les blancs', 0
from public.recettes r, public.ingredients i where r.slug = 'rochers-coco' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'rochers-coco' and i.nom = 'Noix de coco râpée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'rochers-coco' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', 'ou un peu de vanille', 3
from public.recettes r, public.ingredients i where r.slug = 'rochers-coco' and i.nom = 'Sucre vanillé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('cinnamon-rolls-orange', 'Cinnamon rolls de Noël à l''orange', 'Des brioches roulées à la cannelle, parfumées à l''orange et à la fleur d''oranger, avec un glaçage au fromage frais. Parfaites pour le matin de Noël.', 'americaine', 'moyen', 40, 25, 12, 0.45, array['vegetarien', 'halal', 'casher']::text[], array['Dans un grand saladier, mets la farine, la levure et le sel sans qu''ils se touchent, puis le sucre, la fleur d''oranger, l''amande amère, le zeste, l''œuf et le lait tiède.', 'Pétris à la main ou au robot, ajoute 75 g de beurre mou et pétris environ 10 minutes, jusqu''à ce que la pâte ne colle plus.', 'Laisse pousser 1 h dans le four éteint et tiède.', 'Dégaze la pâte et étale-la en grand rectangle. Mélange 130 g de beurre mou, la vergeoise et la cannelle, et étale sur toute la surface.', 'Découpe des bandes de 4 à 5 cm, roule-les et pose-les dans un plat beurré. Couvre et laisse pousser encore 1 h à 1 h 30.', 'Dore au jaune d''œuf et fais cuire 20 à 25 minutes à 180 °C.', 'Mélange le fromage frais, le sucre glace et 2 cuillères à soupe de lait froid, et étale ce glaçage sur les brioches tièdes.']::text[], '@les_recettes_de_joanna', 'https://www.tiktok.com/@partagesderecettes_/video/7305698259337547041', '/recettes/cinnamon-rolls-orange.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'cinnamon-rolls-orange');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 530, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 7, 'g', 'sèche instantanée', 1
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Levure boulangère'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 23, 'cl', 'tiède, + 2 c. à soupe froid pour le glaçage', 2
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 205, 'g', 'mou : 75 g pour la pâte, 130 g pour la garniture', 3
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', '1 pour la pâte, 1 jaune pour dorer', 4
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 40, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Eau de fleur d''oranger'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Extrait d''amande amère'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'pour le zeste, ou une clémentine', 8
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Orange'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 145, 'g', 'ou du sucre roux', 9
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Vergeoise'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 10
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', 'type Philadelphia', 11
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Fromage frais'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 25, 'g', null, 12
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-orange' and i.nom = 'Sucre glace'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('panettone-perdu', 'Panettone perdu', 'Le pain perdu version fêtes, avec de belles tranches de panettone dorées au beurre, une boule de glace et un filet de caramel.', 'italienne', 'facile', 5, 10, 4, 1.5, array['vegetarien', 'halal', 'casher']::text[], array['Bats les œufs avec le lait, le sucre vanillé et le zeste d''orange.', 'Trempe généreusement les tranches de panettone dans ce mélange, des deux côtés.', 'Fais chauffer une noix de beurre dans une poêle et fais dorer les tranches de chaque côté.', 'Sers chaud avec une boule de glace, un filet de caramel et quelques amandes concassées.']::text[], '@lesgourmandisesdeloubna', 'https://www.tiktok.com/@lesgourmandisesdeloubna/video/7315496748292656416', '/recettes/panettone-perdu.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'panettone-perdu');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'tranche', 'épaisses', 0
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Panettone'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'cl', null, 2
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 3
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Sucre vanillé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'pour le zeste', 4
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Orange'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 15, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'boule', 'facultatif', 6
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Glace à la vanille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', 'facultatif', 7
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Caramel au beurre salé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', null, 8
from public.recettes r, public.ingredients i where r.slug = 'panettone-perdu' and i.nom = 'Amandes concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('pain-epices-air-fryer', 'Pain d''épices au air fryer', 'Un pain d''épices moelleux au miel et à l''orange, sans œufs, cuit au air fryer (ou au four). À trancher au petit-déjeuner ou au goûter.', 'francaise', 'facile', 10, 45, 8, 0.5, array['vegetarien', 'halal', 'casher']::text[], array['Mélange le miel, le sucre et le beurre mou jusqu''à ce que ce soit homogène, puis ajoute le jus d''orange et le lait.', 'Ajoute la farine, la cannelle, les quatre-épices et la levure, et mélange sans trop travailler la pâte.', 'Verse dans un moule à cake adapté à ton air fryer, beurré ou recouvert de papier cuisson.', 'Fais cuire 45 minutes à 170 °C au air fryer (ou environ 50 minutes à 160 °C au four). Vérifie avec la pointe d''un couteau, qui doit ressortir sèche, et prolonge de 10 minutes si besoin.', 'Laisse refroidir avant de démouler : il est encore meilleur le lendemain.']::text[], '@lilymotivation13', 'https://www.tiktok.com/@lilymotivation13/video/7313586970721029408', '/recettes/pain-epices-air-fryer.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pain-epices-air-fryer');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'liquide', 0
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Miel'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 50, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Sucre roux'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 70, 'g', 'mou', 2
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'cl', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Jus d''orange'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'cl', 'entier', 4
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', 'ou 100 g de farine de seigle + 100 g de blé', 5
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Farine'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 6
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 7
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Quatre-épices'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'sachet', null, 8
from public.recettes r, public.ingredients i where r.slug = 'pain-epices-air-fryer' and i.nom = 'Levure chimique'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('chocolat-chaud-epice', 'Chocolat chaud épicé maison', 'Un vrai chocolat chaud au chocolat noir, onctueux grâce à un peu de crème et parfumé à la cannelle, à la vanille et au gingembre.', 'francaise', 'facile', 2, 8, 2, 0.6, array['vegetarien', 'halal', 'casher', 'sans_gluten']::text[], array['Fais chauffer le lait et la crème dans une casserole avec la cannelle, la vanille et le gingembre.', 'Surveille pour que le lait ne déborde pas. Dès qu''il bout, baisse le feu.', 'Ajoute le chocolat en morceaux et remue jusqu''à ce qu''il soit fondu, avec un peu de sucre si tu veux.', 'Retire le bâton de cannelle et sers bien chaud.']::text[], '@clement_food', 'https://www.tiktok.com/@clement_food/video/7315081387583753505', '/recettes/chocolat-chaud-epice.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chocolat-chaud-epice');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'cl', null, 0
from public.recettes r, public.ingredients i where r.slug = 'chocolat-chaud-epice' and i.nom = 'Lait'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 5, 'cl', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chocolat-chaud-epice' and i.nom = 'Crème liquide'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', 'ou une pincée en poudre', 2
from public.recettes r, public.ingredients i where r.slug = 'chocolat-chaud-epice' and i.nom = 'Cannelle en bâton'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chocolat-chaud-epice' and i.nom = 'Extrait de vanille'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', 'facultatif', 4
from public.recettes r, public.ingredients i where r.slug = 'chocolat-chaud-epice' and i.nom = 'Gingembre en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 35, 'g', 'pâtissier', 5
from public.recettes r, public.ingredients i where r.slug = 'chocolat-chaud-epice' and i.nom = 'Chocolat noir'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', 'facultatif', 6
from public.recettes r, public.ingredients i where r.slug = 'chocolat-chaud-epice' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)
values ('cinnamon-rolls-poele', 'Cinnamon rolls à la poêle (sans four)', 'Des roulés à la cannelle express avec une pâte à croissants du commerce, cuits à la poêle avec un couvercle. Idéal si tu n''as pas de four. Quantités estimées d''après la vidéo.', 'americaine', 'facile', 15, 15, 4, 0.5, array['vegetarien', 'halal', 'casher']::text[], array['Déroule la pâte et lisse les pointillés en appuyant avec les doigts.', 'Badigeonne de beurre fondu, puis saupoudre de sucre roux et de cannelle.', 'Roule la pâte sur elle-même et place-la 10 minutes au frigo pour qu''elle se coupe plus facilement.', 'Coupe des tranches d''environ 3 cm.', 'Mets un papier cuisson et un peu de beurre dans une poêle, pose les roulés, couvre et fais cuire à feu doux environ 12 à 15 minutes, en les retournant à mi-cuisson.', 'Mélange le sucre glace avec quelques gouttes de jus de citron et nappe les roulés encore tièdes.']::text[], '@willzer.foodz', 'https://www.tiktok.com/@willzer.foodz/video/7303951588299672864', '/recettes/cinnamon-rolls-poele.jpg', 'Image d''illustration générée par IA', null, 'petit_dejeuner', null, null, null, null, true, '[]'::jsonb)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'cinnamon-rolls-poele');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'rouleau', null, 0
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-poele' and i.nom = 'Pâte à croissants'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 30, 'g', 'fondu, ou de la margarine', 1
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-poele' and i.nom = 'Beurre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-poele' and i.nom = 'Sucre roux'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 3
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-poele' and i.nom = 'Cannelle'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-poele' and i.nom = 'Sucre glace'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 0.5, 'pièce', 'pour le jus du glaçage', 5
from public.recettes r, public.ingredients i where r.slug = 'cinnamon-rolls-poele' and i.nom = 'Citron'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
