-- Voorbeelddata: zes verzonnen vacatures met hun volledige tekst. Alle bedrijven en vacatures zijn fictief.
-- Voer dit uit in de SQL Editor van Supabase, na supabase/setup.sql.
-- Veilig om opnieuw te draaien: vacatures die al bestaan (zelfde id) worden overgeslagen.
-- Werk je met embeddings of chunks? Bereken die daarna met /api/embeddings-vullen en /api/chunks-vullen.

insert into public.vacatures (id, functietitel, bedrijf, niveau, salaris_min, salaris_max, vaardigheden, remote, tekst)
values
(
  '11111111-1111-4111-8111-000000000001',
  'Junior Frontend Developer', 'Pixelpeer', 'junior', 2900, 3500,
  array['React', 'TypeScript', 'CSS', 'Git'], false,
  'Junior Frontend Developer bij Pixelpeer in Utrecht

Pixelpeer is een digitaal bureau met twintig collega''s dat websites en webapps bouwt voor musea, theaters en culturele instellingen. Wij zoeken een junior frontend developer die net is afgestudeerd of een bootcamp heeft afgerond en zin heeft om in een klein team snel te groeien.

Wat ga je doen?
Je bouwt nieuwe onderdelen van webapps in React en TypeScript, samen met een senior developer die je begeleidt. Je zet ontwerpen uit Figma om in toegankelijke componenten, je schrijft tests en je doet mee aan code reviews. Elke twee weken presenteer je wat je hebt gebouwd aan de klant.

Wie ben jij?
Je hebt ervaring met React en TypeScript, bijvoorbeeld uit je opleiding of eigen projecten. Je weet hoe je met Git werkt en je vindt toegankelijkheid belangrijk. Je stelt vragen als je iets niet weet en je houdt van samenwerken.

Wat bieden wij?
Een salaris tussen 2900 en 3500 euro bruto per maand. Je kunt twee dagen per week thuiswerken. Je krijgt een opleidingsbudget van 1500 euro per jaar voor cursussen en conferenties, en elke vrijdagmiddag is er tijd om iets nieuws te leren. Je reiskosten met het openbaar vervoer worden volledig vergoed. Een leaseauto bieden we niet, ons kantoor ligt naast het station.

Solliciteren
Stuur je cv en een link naar je GitHub of portfolio. Een opdracht vooraf is er niet, wel een kennismakingsgesprek met het team.'
),
(
  '11111111-1111-4111-8111-000000000002',
  'Medior Full-stack Developer', 'Voltaland Energie', 'medior', 3800, 4700,
  array['Next.js', 'Node.js', 'PostgreSQL', 'TypeScript'], false,
  'Medior Full-stack Developer bij Voltaland Energie in Arnhem. Voltaland Energie levert groene stroom aan ruim honderdduizend huishoudens en bouwt zijn eigen klantportaal. In dat portaal zien klanten hun verbruik, hun zonnepanelen en hun maandbedrag. Wij zoeken een full-stack developer die het portaal verder uitbouwt. Je werkt in een scrumteam met vier developers, een designer en een product owner. Je bouwt features in Next.js en Node.js, je ontwerpt tabellen in PostgreSQL en je koppelt het portaal aan de systemen van de netbeheerder. Je denkt mee over de architectuur en je helpt de junior developers in het team. Je hebt minimaal drie jaar ervaring als developer en je werkt graag aan zowel de frontend als de backend. Ervaring met TypeScript en een relationele database is een must, ervaring met energiedata is mooi meegenomen. Wij bieden een salaris tussen 3800 en 4700 euro bruto per maand en een elektrische leaseauto, die je ook privé mag gebruiken. Je laadt thuis op kosten van de zaak met een laadpaal die wij laten plaatsen. Daarnaast krijg je een dertiende maand, een goed pensioen en 27 vakantiedagen. Thuiswerken kan één dag per week, de andere dagen werk je op ons kantoor in Arnhem. Reageer met je cv en een korte motivatie.'
),
(
  '11111111-1111-4111-8111-000000000003',
  'Senior Backend Developer', 'Datadijk', 'senior', 5200, 6400,
  array['Java', 'Spring Boot', 'Kafka', 'Docker'], true,
  'Senior Backend Developer bij Datadijk (volledig remote)

Datadijk verwerkt meetdata van sensoren in dijken en sluizen, zodat waterschappen op tijd kunnen ingrijpen bij hoog water. Ons platform verwerkt elke dag miljoenen metingen.

Wat ga je doen?
Je ontwerpt en bouwt de services die de meetdata binnenhalen en verwerken, in Java met Spring Boot en Kafka. Je zorgt dat het platform betrouwbaar blijft als er veel data tegelijk binnenkomt, bijvoorbeeld tijdens een storm. Je bent technisch aanspreekpunt voor twee andere backend developers.

Wie ben jij?
Je hebt minimaal zes jaar ervaring met backend development in Java. Je hebt gewerkt met event streaming, bij voorkeur Kafka, en met Docker. Je communiceert helder op afstand, zowel schriftelijk als in videogesprekken.

Wat bieden wij?
Je werkt volledig remote, vanuit heel Nederland. Eén keer per maand komen we samen op een wisselende locatie, de reiskosten daarvoor vergoeden we. We werken 32 uur per week met behoud van een volledig salaris tussen 5200 en 6400 euro bruto per maand. Je krijgt een thuiswerkvergoeding van 50 euro per maand en een budget van 1000 euro om je werkplek in te richten. Een leaseauto is er niet. Wel krijg je 2000 euro per jaar opleidingsbudget.

Solliciteren
Stuur een mail met je cv. In de tweede ronde bespreken we samen een architectuur die je eerder hebt gebouwd.'
),
(
  '11111111-1111-4111-8111-000000000004',
  'Junior UX/UI Designer', 'Studio Kompas', 'junior', 2700, 3200,
  array['Figma', 'Gebruikersonderzoek', 'Prototyping', 'HTML en CSS'], false,
  'Junior UX/UI Designer bij Studio Kompas in Amsterdam. Studio Kompas ontwerpt apps voor reisorganisaties en het openbaar vervoer. Wij zoeken een junior designer die nieuwsgierig is naar hoe mensen apps gebruiken. Je doet mee aan gebruikersonderzoek, je maakt wireframes en klikbare prototypes in Figma en je werkt de ontwerpen uit tot een design system. Je test je ontwerpen met echte reizigers, bijvoorbeeld op een station, en je past ze aan op basis van wat je ziet. Je werkt nauw samen met de frontend developers, dus het is handig als je de basis van HTML en CSS begrijpt. Je hebt een opleiding in interactie- of communicatieontwerp afgerond, of je hebt een portfolio waaruit blijkt dat je het vak beheerst. Je salaris ligt tussen 2700 en 3200 euro bruto per maand. Je krijgt een NS Business Card waarmee je onbeperkt met de trein reist, ook in het weekend, en een fiets van de zaak via een leaseregeling. Thuiswerken kan in overleg, maar de meeste dagen zitten we samen in de studio. Twee keer per jaar ga je met het hele team op inspiratiereis. Solliciteer met je portfolio en een korte uitleg bij één project waar je trots op bent.'
),
(
  '11111111-1111-4111-8111-000000000005',
  'Medior DevOps Engineer', 'Wolkenwerk', 'medior', 4000, 5000,
  array['AWS', 'Terraform', 'Kubernetes', 'CI/CD'], false,
  'Medior DevOps Engineer bij Wolkenwerk in Eindhoven

Wolkenwerk beheert de cloudomgevingen van middelgrote webshops. Als een webshop op Black Friday tien keer zoveel bezoekers krijgt, zorgen wij dat alles blijft draaien.

Wat ga je doen?
Je bouwt en beheert infrastructuur op AWS met Terraform en Kubernetes. Je richt CI/CD-pipelines in, zodat developers van onze klanten veilig en snel kunnen releasen. Je monitort de omgevingen en je lost storingen op. Eens in de zes weken heb je een week bereikbaarheidsdienst.

Wie ben jij?
Je hebt minimaal drie jaar ervaring met cloudinfrastructuur, bij voorkeur AWS. Je werkt met infrastructure as code en je kent Kubernetes. Je blijft rustig als er iets misgaat.

Wat bieden wij?
Een salaris tussen 4000 en 5000 euro bruto per maand. Voor de bereikbaarheidsdienst krijg je een vaste vergoeding per week, en uren die je buiten kantoortijd werkt, worden extra betaald. Je krijgt een leaseauto naar keuze uit een lijst van elektrische auto''s, en een laptop en telefoon van de zaak. Thuiswerken kan drie dagen per week. Je volgt elk jaar een AWS-certificering op onze kosten.

Solliciteren
Reageer met je cv. Het gesprek is met twee engineers uit het team.'
),
(
  '11111111-1111-4111-8111-000000000006',
  'Junior Data Analist', 'Fietsfabriek Noord', 'junior', 2800, 3300,
  array['Python', 'SQL', 'Power BI', 'Excel'], false,
  'Junior Data Analist bij Fietsfabriek Noord in Groningen. Fietsfabriek Noord maakt elektrische bakfietsen en verkoopt die via dealers in heel Europa. We willen beter begrijpen welke fietsen waar verkocht worden en waarom klanten ze terugbrengen. Daarvoor zoeken we een junior data analist. Je haalt data op uit onze webshop, de dealersystemen en de reparatiewerkplaats met SQL, je analyseert die in Python en je maakt dashboards in Power BI voor het management. Je presenteert je inzichten zelf aan de afdelingen verkoop en productie. Je hebt een hbo- of wo-opleiding afgerond, bijvoorbeeld in data science, econometrie of informatica, of je hebt een vergelijkbare bootcamp gedaan. Je kunt goed uitleggen wat je ziet, ook aan collega''s zonder technische achtergrond. Je verdient tussen 2800 en 3300 euro bruto per maand. Natuurlijk krijg je een elektrische fiets van de zaak, die je na drie jaar mag houden. Je reiskosten worden vergoed, en je hebt een opleidingsbudget van 1000 euro per jaar. Een leaseauto bieden we niet. Thuiswerken kan twee dagen per week. In de fabriek staat elke dag een gratis lunch klaar. Solliciteer met je cv en een voorbeeld van een analyse die je hebt gemaakt.'
)
on conflict (id) do nothing;
