// RAG: hier komt alles rond chunks op één plek.

// TODO: maak een functie maakChunks(tekst, grootte, overlap) die een tekst in stukken knipt.
//       Kies de grootte en de overlap in de oefening. Geplakte teksten hebben vaak geen witregels meer:
//       knip dan op lengte, en schuif op naar de laatste punt, zodat een zin niet halverwege stopt.

// TODO: maak een functie die bepaalt welke tekst je per chunk embedt.
//       Zet boven de chunk een korte aanduiding van de vacature, zoals de functietitel en het bedrijf.

// TODO: maak een functie indexeerVacature(vacatureId, vacature, tekst) die:
//       - de tekst in chunks knipt
//       - met embedMany() in één keer de embeddings van alle chunks maakt
//       - de chunks opslaat in je nieuwe tabel. In de gegenereerde types is een vector-kolom een string: gebruik JSON.stringify()

export {};
