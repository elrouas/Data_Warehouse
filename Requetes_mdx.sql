--------------------------------------------------------------------------------------------- Requetes MDX------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------- Requete 1 ---------------------------------------------------------------------------------------------------------
--- Le pourcentage de dépenses pour chaque famille de produits (Product familly) par rapport aux différents niveaux de revenu, aux différentes professions et aux différents nombres d'enfants à la maison. Ensuite, les mêmes analyses pour toutes les catégories (Product category).
----------------------------------------------------------------------------------------------Product---------------------------------------------------------------------------------------------------------
WITH 
MEMBER [Measures].[Percentage Sales] AS 
  ([Measures].[Store Sales] / Sum([Product].[Product Family].Members, [Measures].[Store Sales])),
FORMAT_STRING = "Percent"

SELECT 
  NON EMPTY 
    {[Product].[Product Family].Members} * 
    {[Yearly Income].[All Yearly Incomes].Children} * 
    {[Occupation].[All Occupations].Children} *
    {[Number_children_at_home].Members} ON ROWS,
  {[Measures].[Store Sales], [Measures].[Percentage Sales]} ON COLUMNS
FROM [projetDW]

---------------------------------------------------------------------------Category -----------------------------------------------------------------------------------------------------------------------------
WITH 
MEMBER [Measures].[Percentage Sales] AS 
  ([Measures].[Store Sales] / Sum([Product].[Product Family].Members, [Measures].[Store Sales])),
FORMAT_STRING = "Percent"

SELECT 
  NON EMPTY 
    {[Product].[Product Category].Members} * 
    {[Yearly Income].[All Yearly Incomes].Children} * 
    {[Occupation].[All Occupations].Children} *
    {[Number_children_at_home].Members} ON ROWS,
  {[Measures].[Store Sales], [Measures].[Percentage Sales]} ON COLUMNS
FROM [projetDW]
--------------------------------------------------------------------------- Requete 2 ----------------------------------------------------

--- Pour 1997 et 1998, montrer les moyennes mobiles centrées de « Store sales », « Store cost » et « Units sales » pour toutes les catégories (Product category) dans la famille de boissons (drink), dans la famille de nourritures (food), dans la famille de non consommable (non-consumable)

WITH
member [Measures].[MoyenMobileCentre Store Sales] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Store sales])+ ([Time].NextMember, [Measures].[Store sales]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Store sales]) +([Time].CurrentMember, [Measures].[Store sales]))/2,

			(([Time].PrevMember, [Measures].[Store sales]) + 
			([Time].CurrentMember, [Measures].[Store sales]) + 
			([Time].NextMember, [Measures].[Store sales]))/3 
		)
 )'

  member [Measures].[MoyenMobileCentre Store Cost] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Store Cost])+ ([Time].NextMember, [Measures].[Store Cost]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Store Cost]) +([Time].CurrentMember, [Measures].[Store Cost]))/2,

			(([Time].PrevMember, [Measures].[Store Cost]) + 
			([Time].CurrentMember, [Measures].[Store Cost]) + 
			([Time].NextMember, [Measures].[Store Cost]))/3 
		)
 )'

member [Measures].[MoyenMobileCentre Unit Sales] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Unit sales])+ ([Time].NextMember, [Measures].[Unit sales]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Unit sales]) +([Time].CurrentMember, [Measures].[Unit sales]))/2,

			(([Time].PrevMember, [Measures].[Unit sales]) + 
			([Time].CurrentMember, [Measures].[Unit sales]) + 
			([Time].NextMember, [Measures].[Unit sales]))/3 
		)
 )'

SELECT {[Measures].[MoyenMobileCentre Store Sales],
		[Measures].[MoyenMobileCentre Store Cost],
		[Measures].[MoyenMobileCentre Unit Sales]}
ON Columns, 
CrossJoin({Descendants([Time].[1997],2), Descendants([Time].[1998],2)}, 
 		{[Product].[Product Category].members} )
 		 ON ROWS
from [projetDW]


-- pour les différents niveaux de revenu
WITH
member [Measures].[MoyenMobileCentre Store Sales] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Store sales])+ ([Time].NextMember, [Measures].[Store sales]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Store sales]) +([Time].CurrentMember, [Measures].[Store sales]))/2,

			(([Time].PrevMember, [Measures].[Store sales]) + 
			([Time].CurrentMember, [Measures].[Store sales]) + 
			([Time].NextMember, [Measures].[Store sales]))/3 
		)
 )'

  member [Measures].[MoyenMobileCentre Store Cost] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Store Cost])+ ([Time].NextMember, [Measures].[Store Cost]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Store Cost]) +([Time].CurrentMember, [Measures].[Store Cost]))/2,

			(([Time].PrevMember, [Measures].[Store Cost]) + 
			([Time].CurrentMember, [Measures].[Store Cost]) + 
			([Time].NextMember, [Measures].[Store Cost]))/3 
		)
 )'

member [Measures].[MoyenMobileCentre Unit Sales] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Unit sales])+ ([Time].NextMember, [Measures].[Unit sales]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Unit sales]) +([Time].CurrentMember, [Measures].[Unit sales]))/2,

			(([Time].PrevMember, [Measures].[Unit sales]) + 
			([Time].CurrentMember, [Measures].[Unit sales]) + 
			([Time].NextMember, [Measures].[Unit sales]))/3 
		)
 )'

SELECT {[Measures].[MoyenMobileCentre Store Sales],
		[Measures].[MoyenMobileCentre Store Cost],
		[Measures].[MoyenMobileCentre Unit Sales]}
ON Columns, 
CrossJoin({Descendants([Time].[1997],2), Descendants([Time].[1998],2)}, 
 		{[Occupation].members} )
 		 ON ROWS
from [projetDW]

-- pour les différents niveau d'éducation 
WITH
member [Measures].[MoyenMobileCentre Store Sales] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Store sales])+ ([Time].NextMember, [Measures].[Store sales]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [MeASures].[Store sales]) +([Time].CurrentMember, [Measures].[Store sales]))/2,

			(([Time].PrevMember, [Measures].[Store sales]) + 
			([Time].CurrentMember, [Measures].[Store sales]) + 
			([Time].NextMember, [Measures].[Store sales]))/3 
		)
 )'

  member [Measures].[MoyenMobileCentre Store Cost] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Store Cost])+ ([Time].NextMember, [Measures].[Store Cost]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Store Cost]) +([Time].CurrentMember, [Measures].[Store Cost]))/2,

			(([Time].PrevMember, [Measures].[Store Cost]) + 
			([Time].CurrentMember, [Measures].[Store Cost]) + 
			([Time].NextMember, [Measures].[Store Cost]))/3 
		)
 )'

member [Measures].[MoyenMobileCentre Unit Sales] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Unit sales])+ ([Time].NextMember, [Measures].[Unit sales]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Unit sales]) +([Time].CurrentMember, [Measures].[Unit sales]))/2,

			(([Time].PrevMember, [Measures].[Unit sales]) + 
			([Time].CurrentMember, [Measures].[Unit sales]) + 
			([Time].NextMember, [Measures].[Unit sales]))/3 
		)
 )'

SELECT {[Measures].[MoyenMobileCentre Store Sales],
		[Measures].[MoyenMobileCentre Store Cost],
		[Measures].[MoyenMobileCentre Unit Sales]}
ON Columns, 
CrossJoin({Descendants([Time].[1997],2), Descendants([Time].[1998],2)}, 
 		{[Education].members} )
 		 ON ROWS
from [projetDW]
-- pour les différents nombres d'enfants à la maison

WITH
member [Measures].[MoyenMobileCentre Store Sales] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Store sales])+ ([Time].NextMember, [Measures].[Store sales]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Store sales]) +([Time].CurrentMember, [Measures].[Store sales]))/2,

			(([Time].PrevMember, [Measures].[Store sales]) + 
			([Time].CurrentMember, [Measures].[Store sales]) + 
			([Time].NextMember, [Measures].[Store sales]))/3 
		)
 )'

  member [Measures].[MoyenMobileCentre Store Cost] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Store Cost])+ ([Time].NextMember, [Measures].[Store Cost]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Store Cost]) +([Time].CurrentMember, [Measures].[Store Cost]))/2,

			(([Time].PrevMember, [Measures].[Store Cost]) + 
			([Time].CurrentMember, [Measures].[Store Cost]) + 
			([Time].NextMember, [Measures].[Store Cost]))/3 
		)
 )'

member [Measures].[MoyenMobileCentre Unit Sales] AS
'iif(isEmpty([Time].PrevMember), 

		(([Time].CurrentMember, [Measures].[Unit sales])+ ([Time].NextMember, [Measures].[Unit sales]))/2 ,

		iif(isEmpty([Time].NextMember),

			 (([Time].PrevMember, [Measures].[Unit sales]) +([Time].CurrentMember, [Measures].[Unit sales]))/2,

			(([Time].PrevMember, [Measures].[Unit sales]) + 
			([Time].CurrentMember, [Measures].[Unit sales]) + 
			([Time].NextMember, [Measures].[Unit sales]))/3 
		)
 )'

SELECT {[Measures].[MoyenMobileCentre Store Sales],
		[Measures].[MoyenMobileCentre Store Cost],
		[Measures].[MoyenMobileCentre Unit Sales]}
ON Columns, 
CrossJoin({Descendants([Time].[1997],2), Descendants([Time].[1998],2)}, 
 		{[Number_children_at_home].members} )
 		 ON ROWS
from [projetDW]




--------------------------------------------------------------------------------------------- Requete 3 ---------------------------------------------------------------------------------------------------------
--- Trouvez les premières cinq marques (Brand name) ayant les plus grands chiffres d'affaires (Store sales) au niveau de catégories (Product category) dans la famille de nourritures (food) pour les différents niveaux de revenu, pour les différentes professions, pour les différents niveaux d'éducation et pour les différents nombres d'enfants à la maison

WITH 
SET [Top Brands] AS
    TopCount(
        [Product].[Brand Name].Members, 
        5, 
        ([Measures].[Store Sales], [Product].[Product Family].[Food])
    )
SELECT 
    NON EMPTY 
        [Top Brands] ON ROWS,
    NON EMPTY 
        {
            [Measures].[Store Sales]
        } ON COLUMNS
FROM [projetDW]
WHERE (
    CrossJoin([Yearly Income].Members, 
    CrossJoin([Occupation].Members, 
    CrossJoin([Education].Members, [Number_children_at_home].Members)))
)


------------------------------------------------------------------------------------------------- Requete 4--------------------------------------------------------------------------------------------------
--- Similaire à l'analyse précédente, trouvez les premières cinq marques (Brand name) ayant les plus grands bénéfices (Store sales – Store cost) au niveau de catégories (Product category) dans la famille de nourritures (food) pour les différents niveaux de revenu, pour les différentes professions, pour les différents niveaux d'éducation et pour les différents nombres d'enfants à la maison. Est-ce qu'il y des remarques particulières ?
--Niveau de revenu ([Income])
WITH
MEMBER [Measures].[Store Profit] AS '[Measures].[Store Sales] - [Measures].[Store Cost]'

SET Top5Brands AS
TopCount(
    Filter([Product].[Brand Name].Members, [Measures].[Store Profit] > 0),
    5,
    [Measures].[Store Profit]
)

SELECT
{
    [Measures].[Store Profit]
} ON COLUMNS,
Top5Brands ON ROWS
FROM [projetDW]
WHERE {[Time].[1997], [Time].[1998]} * [Yearly Income].Members

--Profession ([Occupation])
WITH
MEMBER [Measures].[Store Profit] AS '[Measures].[Store Sales] - [Measures].[Store Cost]'

SET Top5Brands AS
TopCount(
    Filter([Product].[Brand Name].Members, [Measures].[Store Profit] > 0),
    5,
    [Measures].[Store Profit]
)

SELECT
{
    [Measures].[Store Profit]
} ON COLUMNS,
Top5Brands ON ROWS
FROM [projetDW]
WHERE {[Time].[1997], [Time].[1998]} * [Occupation].Members


--Niveau d'éducation ([Education])

WITH
MEMBER [Measures].[Store Profit] AS '[Measures].[Store Sales] - [Measures].[Store Cost]'

SET Top5Brands AS
TopCount(
    Filter([Product].[Brand Name].Members, [Measures].[Store Profit] > 0),
    5,
    [Measures].[Store Profit]
)

SELECT
{
    [Measures].[Store Profit]
} ON COLUMNS,
Top5Brands ON ROWS
FROM [projetDW]
WHERE {[Time].[1997], [Time].[1998]} * [education].Members

--Nombre d'enfants à la maison ([Marital Status].[Number of children at home] ou une dimension similaire si présente)
WITH
MEMBER [Measures].[Store Profit] AS '[Measures].[Store Sales] - [Measures].[Store Cost]'

SET Top5Brands AS
TopCount(
    Filter([Product].[Brand Name].Members, [Measures].[Store Profit] > 0),
    5,
    [Measures].[Store Profit]
)

SELECT
{
    [Measures].[Store Profit]
} ON COLUMNS,
Top5Brands ON ROWS
FROM [projetDW]
WHERE {[Time].[1997], [Time].[1998]} * [Number_children_at_home].Members


--------------------------------------------------------------------------------------------- Requete 5 -------------------------------------------------------------------------------------------------------
--- Est-ce que l'hypothèse « les familles nombreuses ont la tendance d'acheter des nourritures (food) moins chers » est vraie dans ces données? Donner votre opinion avec des justifications.
SELECT
{[Measures].[Unit Sales], [Measures].[Store Cost], [Measures].[Store Sales]} ON COLUMNS,
{[Product].[All Products].[Food].Children} ON ROWS
FROM [projetDW]
WHERE {[Number_children_at_home].[1] : [Number_children_at_home].[5]} 
--------------------------------------------------------------------------------------------- Requetes 6 ------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------Autres analyses-----------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------Requete 6-1 la ville qui consomme le plus d'alcool----------------------------------------------------------------------------
SELECT
  ORDER([Customers].[City].Members, [Measures].[Store Sales], BDESC).ITEM(0) ON COLUMNS,
  {[Measures].[Store Sales]} ON ROWS
FROM [projetDW]
WHERE [Product].[Drink].[Alcoholic Beverages]* {[Time].[1997], [Time].[1998]}
---------------------------------------------------------------------------------Requete 6-2 l'occupation qui consomme le moins d'alcool-------------------------------------------------------------------------
SELECT
  BOTTOMCOUNT([Occupation].[Occupation].Members, 1, [Measures].[Store Sales]) ON COLUMNS,
  {[Measures].[Store Sales]} ON ROWS
FROM [projetDW]
WHERE [Product].[Drink].[Alcoholic Beverages] * {[Time].[1997], [Time].[1998]}
------------------------------------------------------------------------ Requete 6-3 les différentes occupations avec leurs ventes d'alcool respectives---------------------------------------------------------
SELECT
  {[Occupation].[Occupation].Members} ON COLUMNS,
  {[Measures].[Store Sales]} ON ROWS
FROM [projetDW]
WHERE [Product].[Drink].[Alcoholic Beverages] * {[Time].[1997], [Time].[1998]}

