begin;

create table if not exists public."character" (
  id text primary key not null,
  name text,
  alter_ego jsonb,
  species text,
  team_affiliations jsonb,
  abilities jsonb,
  alignment text,
  source_url text
);

insert into public."character" (
  id,
  name,
  alter_ego,
  species,
  team_affiliations,
  abilities,
  alignment,
  source_url
)
select
  entry->>'id',
  entry->>'name',
  case when entry->'alterEgo' is null or entry->'alterEgo' = 'null'::jsonb then null else entry->'alterEgo' end,
  entry->>'species',
  case when entry->'teamAffiliations' is null or entry->'teamAffiliations' = 'null'::jsonb then null else entry->'teamAffiliations' end,
  case when entry->'abilities' is null or entry->'abilities' = 'null'::jsonb then null else entry->'abilities' end,
  entry->>'alignment',
  entry->>'sourceUrl'
from jsonb_array_elements(($json$
[
  {
    "id": "c1a1f6d2-9e3b-4a7c-8b1a-1f2e3d4c5001",
    "name": "Spider-Man",
    "alterEgo": [
      "Peter Parker",
      "Miles Morales",
      "Ben Reilly",
      "Otto Octavius"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Avengers",
      "Fantastic Four",
      "S.H.I.E.L.D."
    ],
    "abilities": [
      "Wall-crawling",
      "Spider-sense precognition",
      "Superhuman strength, speed, and agility",
      "Genius-level intellect",
      "Web-shooting technology"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Spider-Man"
  },
  {
    "id": "d2b2e7f3-1a4c-4b8d-9c2b-2a3e4f5d6002",
    "name": "Iron Man",
    "alterEgo": [
      "Tony Stark"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers",
      "Illuminati",
      "S.H.I.E.L.D."
    ],
    "abilities": [
      "Powered exoskeleton armor",
      "Advanced weapon systems",
      "Flight",
      "Artificial intelligence integration",
      "Genius-level engineering intellect"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Iron_Man"
  },
  {
    "id": "e3c3f8a4-2b5d-4c9e-1d3c-3b4f5e6a7003",
    "name": "Captain America",
    "alterEgo": [
      "Steve Rogers"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [
      "Avengers",
      "S.H.I.E.L.D."
    ],
    "abilities": [
      "Peak human strength, speed, endurance",
      "Master tactician and strategist",
      "Expert hand-to-hand combatant",
      "Vibranium shield mastery"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Captain_America"
  },
  {
    "id": "f4d4a9b5-3c6e-4d1f-2e4d-4c5e6f7a8004",
    "name": "Thor",
    "alterEgo": [
      "Thor Odinson"
    ],
    "species": "Asgardian",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "God of Thunder physiology",
      "Mjolnir enchantment control",
      "Weather manipulation",
      "Superhuman strength and durability",
      "Interdimensional travel"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Thor_(Marvel_Comics)"
  },
  {
    "id": "a5e5b0c6-4d7f-4e2a-3f5e-5d6e7f8a9005",
    "name": "Hulk",
    "alterEgo": [
      "Bruce Banner"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Avengers",
      "Defenders"
    ],
    "abilities": [
      "Unlimited strength scaling with rage",
      "Rapid regeneration",
      "Extreme durability",
      "Gamma radiation emission"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Hulk"
  },
  {
    "id": "b6f6c1d7-5e8a-4f3b-4a6f-6e7f8a9b0006",
    "name": "Wolverine",
    "alterEgo": [
      "James Howlett",
      "Logan",
      "Weapon X",
      "Patch"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Avengers",
      "X-Force",
      "Alpha Flight"
    ],
    "abilities": [
      "Regenerative healing factor",
      "Adamantium skeleton and claws",
      "Enhanced senses",
      "Superhuman strength and agility",
      "Expert combatant",
      "Extended lifespan"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Wolverine_(character)"
  },
  {
    "id": "c7a7d2e8-6f9b-4a4c-5b7a-7f8a9b0c1007",
    "name": "Doctor Strange",
    "alterEgo": [
      "Stephen Strange"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers",
      "Defenders",
      "Illuminati"
    ],
    "abilities": [
      "Mastery of mystic arts",
      "Time manipulation (Eye of Agamotto)",
      "Astral projection",
      "Dimensional travel",
      "Spell casting"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Doctor_Strange"
  },
  {
    "id": "d8b8e3f9-7a1c-4b5d-6c8b-8a9b0c1d2008",
    "name": "Scarlet Witch",
    "alterEgo": [
      "Wanda Maximoff"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Reality warping",
      "Chaos magic manipulation",
      "Probability alteration",
      "Telekinesis",
      "Energy projection"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Scarlet_Witch"
  },
  {
    "id": "e9c9f4a0-8b2d-4c6e-7d9c-9b0c1d2e3009",
    "name": "Magneto",
    "alterEgo": [
      "Erik Lehnsherr",
      "Max Eisenhardt"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "Brotherhood of Mutants",
      "X-Men"
    ],
    "abilities": [
      "Magnetic field manipulation",
      "Metal control",
      "Electromagnetic spectrum manipulation",
      "Force field generation",
      "Flight"
    ],
    "alignment": "Lawful Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Magneto_(Marvel_Comics)"
  },
  {
    "id": "f0d0a5b1-9c3e-4d7f-8e0d-0c1d2e3f4010",
    "name": "Thanos",
    "alterEgo": [],
    "species": "Eternal",
    "teamAffiliations": [],
    "abilities": [
      "Superhuman strength and durability",
      "Genius-level intellect",
      "Energy and matter manipulation",
      "Immortality",
      "Infinity Gauntlet mastery"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Thanos"
  },
  {
    "id": "a11e6c21-1b2c-4d3e-8f01-111213141511",
    "name": "Black Widow",
    "alterEgo": [
      "Natasha Romanoff",
      "Natalia Romanova"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers",
      "S.H.I.E.L.D."
    ],
    "abilities": [
      "Master spy and assassin",
      "Expert martial artist",
      "Peak human agility and endurance",
      "Weapons and firearms expertise",
      "Advanced espionage tactics"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Black_Widow_(Natasha_Romanova)"
  },
  {
    "id": "b22f7d32-2c3d-5e4f-9a12-212223242522",
    "name": "Black Panther",
    "alterEgo": [
      "T'Challa"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [
      "Avengers",
      "Illuminati"
    ],
    "abilities": [
      "Enhanced strength, speed, and senses (Heart-Shaped Herb)",
      "Genius-level intellect",
      "Master tactician and strategist",
      "Vibranium suit and technology",
      "Expert martial artist"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Black_Panther_(character)"
  },
  {
    "id": "c33g8e43-3d4e-6f5a-0b23-313233343533",
    "name": "Deadpool",
    "alterEgo": [
      "Wade Wilson",
      "Jack",
      "Thom Cruz"
    ],
    "species": "Mutate",
    "teamAffiliations": [
      "X-Force",
      "Avengers"
    ],
    "abilities": [
      "Regenerative healing factor",
      "Expert marksman and swordsman",
      "Peak human agility and reflexes",
      "Immunity to telepathy",
      "Breaking the fourth wall (meta-awareness)"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Deadpool"
  },
  {
    "id": "d44h9f54-4e5f-7a6b-1c34-414243444544",
    "name": "Vision",
    "alterEgo": [],
    "species": "Android",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Density manipulation (intangibility and super density)",
      "Flight",
      "Energy projection (solar gem)",
      "Superhuman strength",
      "Artificial intelligence processing"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Vision_(Marvel_Comics)"
  },
  {
    "id": "e55i0g65-5f6a-8b7c-2d45-515253545655",
    "name": "Captain Marvel",
    "alterEgo": [
      "Carol Danvers"
    ],
    "species": "Human/Kree hybrid",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Flight",
      "Energy absorption and projection",
      "Binary form (cosmic energy amplification)",
      "Enhanced reflexes"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Captain_Marvel_(Carol_Danvers)"
  },
  {
    "id": "f66j1h76-6a7b-9c8d-3e56-616263646766",
    "name": "Loki",
    "alterEgo": [
      "Loki Laufeyson"
    ],
    "species": "Frost Giant / Asgardian",
    "teamAffiliations": [],
    "abilities": [
      "Illusion casting",
      "Shape-shifting",
      "Magic and sorcery",
      "Enhanced strength and durability",
      "Longevity"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Loki_(Marvel_Comics)"
  },
  {
    "id": "a77k2i87-7b8c-0d9e-4f67-717273747877",
    "name": "Green Goblin",
    "alterEgo": [
      "Norman Osborn"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Dark Avengers"
    ],
    "abilities": [
      "Superhuman strength and agility",
      "Genius-level intellect",
      "Advanced weaponry (Goblin gear)",
      "Regeneration",
      "Enhanced durability"
    ],
    "alignment": "Chaotic Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Green_Goblin"
  },
  {
    "id": "b88l3j98-8c9d-1e0f-5a78-818283848988",
    "name": "Professor X",
    "alterEgo": [
      "Charles Xavier"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Illuminati"
    ],
    "abilities": [
      "Omega-level telepathy",
      "Mind control and manipulation",
      "Astral projection",
      "Psychic illusions",
      "Memory alteration"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Professor_X"
  },
  {
    "id": "c99m4k09-9d0e-2f1a-6b89-919293949099",
    "name": "Storm",
    "alterEgo": [
      "Ororo Munroe"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Avengers"
    ],
    "abilities": [
      "Weather manipulation",
      "Flight",
      "Atmospheric control",
      "Lightning generation",
      "Environmental adaptation"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Storm_(Marvel_Comics)"
  },
  {
    "id": "d00n5l10-0e1f-3a2b-7c90-a1a2a3a4a500",
    "name": "Cyclops",
    "alterEgo": [
      "Scott Summers"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "X-Factor"
    ],
    "abilities": [
      "Optic energy blasts",
      "Precision targeting and spatial awareness",
      "Master tactician",
      "Leadership skills"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Cyclops_(Marvel_Comics)"
  },
  {
    "id": "e11a6b21-1c2d-4e3f-8a01-212223242531",
    "name": "Jean Grey",
    "alterEgo": [
      "Marvel Girl",
      "Phoenix",
      "Dark Phoenix"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "X-Factor"
    ],
    "abilities": [
      "Omega-level telepathy",
      "Telekinesis",
      "Phoenix Force host",
      "Energy manipulation",
      "Resurrection"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Jean_Grey"
  },
  {
    "id": "f22b7c32-2d3e-5f4a-9b12-222324252632",
    "name": "Rogue",
    "alterEgo": [
      "Anna Marie"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Avengers"
    ],
    "abilities": [
      "Power absorption through touch",
      "Memory absorption",
      "Superhuman strength (from Ms. Marvel)",
      "Flight",
      "Durability"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Rogue_(Marvel_Comics)"
  },
  {
    "id": "a33c8d43-3e4f-6a5b-0c23-232425262733",
    "name": "Gambit",
    "alterEgo": [
      "Remy LeBeau"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Thieves Guild"
    ],
    "abilities": [
      "Kinetic energy manipulation",
      "Charging objects to explode",
      "Expert thief and acrobat",
      "Hypnotic charm"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Gambit_(Marvel_Comics)"
  },
  {
    "id": "b44d9e54-4f5a-7b6c-1d34-242526272834",
    "name": "Beast",
    "alterEgo": [
      "Henry 'Hank' McCoy"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Avengers"
    ],
    "abilities": [
      "Superhuman strength and agility",
      "Enhanced senses",
      "Genius-level intellect",
      "Biochemistry expertise"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Beast_(Marvel_Comics)"
  },
  {
    "id": "c55e0f65-5a6b-8c7d-2e45-252627282935",
    "name": "Nightcrawler",
    "alterEgo": [
      "Kurt Wagner"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men"
    ],
    "abilities": [
      "Teleportation via brimstone portals",
      "Enhanced agility and reflexes",
      "Prehensile tail",
      "Wall-crawling"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Nightcrawler_(character)"
  },
  {
    "id": "d66f1g76-6b7c-9d8e-3f56-262728293a36",
    "name": "Iceman",
    "alterEgo": [
      "Bobby Drake"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men"
    ],
    "abilities": [
      "Cryokinesis (ice manipulation)",
      "Transformation into organic ice",
      "Temperature control",
      "Ice construct creation"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Iceman_(character)"
  },
  {
    "id": "e77g2h87-7c8d-0e9f-4a67-2728292a3b37",
    "name": "Colossus",
    "alterEgo": [
      "Piotr Rasputin"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men"
    ],
    "abilities": [
      "Organic steel transformation",
      "Superhuman strength and durability",
      "Enhanced stamina",
      "Resistance to injury"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Colossus_(character)"
  },
  {
    "id": "f88h3i98-8d9e-1f0a-5b78-28292a3b4c38",
    "name": "Silver Surfer",
    "alterEgo": [
      "Norrin Radd"
    ],
    "species": "Zenn-Lavian",
    "teamAffiliations": [
      "Defenders"
    ],
    "abilities": [
      "Power Cosmic manipulation",
      "Energy absorption and projection",
      "Interstellar travel",
      "Matter manipulation",
      "Superhuman strength"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Silver_Surfer"
  },
  {
    "id": "a99i4j09-9e0f-2a1b-6c89-292a3b4c5d39",
    "name": "Galactus",
    "alterEgo": [
      "Galan"
    ],
    "species": "Cosmic entity",
    "teamAffiliations": [],
    "abilities": [
      "Cosmic energy manipulation",
      "Matter transmutation",
      "Planetary consumption",
      "Reality warping",
      "Near-omniscience"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Galactus"
  },
  {
    "id": "b00j5k10-0f1a-3b2c-7d90-2a3b4c5d6e40",
    "name": "Daredevil",
    "alterEgo": [
      "Matt Murdock"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Defenders",
      "Avengers"
    ],
    "abilities": [
      "Radar sense (enhanced perception)",
      "Peak human agility and reflexes",
      "Master martial artist",
      "Enhanced hearing, smell, and touch"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Daredevil_(Marvel_Comics_character)"
  },
  {
    "id": "c11a6b21-1c2d-4e3f-8a01-303132333431",
    "name": "Punisher",
    "alterEgo": [
      "Frank Castle"
    ],
    "species": "Human",
    "teamAffiliations": [],
    "abilities": [
      "Expert marksman",
      "Military tactics and strategy",
      "Hand-to-hand combat mastery",
      "Weapons and explosives expertise",
      "High pain tolerance"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Punisher"
  },
  {
    "id": "d22b7c32-2d3e-5f4a-9b12-313233343532",
    "name": "Blade",
    "alterEgo": [
      "Eric Brooks"
    ],
    "species": "Dhampir (half-vampire)",
    "teamAffiliations": [
      "Midnight Sons",
      "Avengers"
    ],
    "abilities": [
      "Immunity to vampire bites",
      "Enhanced strength, speed, and senses",
      "Regeneration",
      "Expert swordsman",
      "Vampire hunting expertise"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Blade_(character)"
  },
  {
    "id": "e33c8d43-3e4f-6a5b-0c23-323334353633",
    "name": "Ghost Rider",
    "alterEgo": [
      "Johnny Blaze",
      "Robbie Reyes",
      "Danny Ketch"
    ],
    "species": "Human / Spirit of Vengeance",
    "teamAffiliations": [
      "Midnight Sons",
      "Avengers"
    ],
    "abilities": [
      "Hellfire manipulation",
      "Penance Stare",
      "Superhuman strength and durability",
      "Mystical chain weapon",
      "Interdimensional travel"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Ghost_Rider"
  },
  {
    "id": "f44d9e54-4f5a-7b6c-1d34-333435363734",
    "name": "Moon Knight",
    "alterEgo": [
      "Marc Spector",
      "Steven Grant",
      "Jake Lockley"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers",
      "Defenders"
    ],
    "abilities": [
      "Peak human strength and endurance",
      "Expert martial artist",
      "Multiple personality identities",
      "Enhanced abilities under moonlight (Khonshu blessing)",
      "Weapons and gadget expertise"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Moon_Knight"
  },
  {
    "id": "a55e0f65-5a6b-8c7d-2e45-343536373835",
    "name": "She-Hulk",
    "alterEgo": [
      "Jennifer Walters"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Avengers",
      "Fantastic Four"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Regeneration",
      "Maintained intelligence in Hulk form",
      "Legal expertise",
      "Fourth-wall awareness"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/She-Hulk"
  },
  {
    "id": "b66f1g76-6b7c-9d8e-3f56-353637383936",
    "name": "Ant-Man",
    "alterEgo": [
      "Hank Pym",
      "Scott Lang",
      "Eric O'Grady"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Size manipulation via Pym Particles",
      "Communication with ants",
      "Genius-level intellect (Hank Pym)",
      "Stealth infiltration"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Ant-Man"
  },
  {
    "id": "c77g2h87-7c8d-0e9f-4a67-363738394037",
    "name": "Wasp",
    "alterEgo": [
      "Janet van Dyne",
      "Hope van Dyne",
      "Nadia van Dyne"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Size manipulation",
      "Flight via wings",
      "Bio-electric energy blasts (stingers)",
      "Combat agility"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Wasp_(character)"
  },
  {
    "id": "d88h3i98-8d9e-1f0a-5b78-373839404138",
    "name": "Falcon",
    "alterEgo": [
      "Sam Wilson"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Flight via wing harness",
      "Telepathic link with birds",
      "Aerial combat expertise",
      "Military training"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Falcon_(comics)"
  },
  {
    "id": "e99i4j09-9e0f-2a1b-6c89-383940414239",
    "name": "Winter Soldier",
    "alterEgo": [
      "Bucky Barnes",
      "James Buchanan Barnes"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [
      "Avengers",
      "Thunderbolts"
    ],
    "abilities": [
      "Enhanced strength and reflexes",
      "Cybernetic arm with super strength",
      "Expert assassin and marksman",
      "Espionage training"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Bucky_Barnes"
  },
  {
    "id": "f00j5k10-0f1a-3b2c-7d90-394041424340",
    "name": "Hawkeye",
    "alterEgo": [
      "Clint Barton",
      "Kate Bishop"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Master archer",
      "Exceptional accuracy and reflexes",
      "Hand-to-hand combat skills",
      "Tactical expertise"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Hawkeye_(Clint_Barton)"
  },
  {
    "id": "a41f6c21-1b2c-4d3e-8f01-404142434541",
    "name": "War Machine",
    "alterEgo": [
      "James Rhodes",
      "Rhodey"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Powered armor suit",
      "Heavy artillery weapon systems",
      "Flight",
      "Military combat training"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/War_Machine"
  },
  {
    "id": "b42g7d32-2c3d-5e4f-9a12-414243444642",
    "name": "Shang-Chi",
    "alterEgo": [
      "Zheng Shang-Chi"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Master martial artist",
      "Chi manipulation",
      "Peak human physical condition",
      "Weapons mastery"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Shang-Chi"
  },
  {
    "id": "c43h8e43-3d4e-6f5a-0b23-424344454743",
    "name": "Ms. Marvel",
    "alterEgo": [
      "Kamala Khan"
    ],
    "species": "Inhuman",
    "teamAffiliations": [
      "Avengers",
      "Champions"
    ],
    "abilities": [
      "Shape-shifting (embiggening)",
      "Elasticity",
      "Healing factor",
      "Size manipulation"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Kamala_Khan"
  },
  {
    "id": "d44i9f54-4e5f-7a6b-1c34-434445464844",
    "name": "Kate Bishop",
    "alterEgo": [
      "Katherine Bishop"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Young Avengers"
    ],
    "abilities": [
      "Master archer",
      "Martial arts training",
      "Acrobatics",
      "Swordsmanship"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Kate_Bishop"
  },
  {
    "id": "e45j0g65-5f6a-8b7c-2d45-444546474945",
    "name": "America Chavez",
    "alterEgo": [
      "Miss America"
    ],
    "species": "Utopian Parallel",
    "teamAffiliations": [
      "Young Avengers",
      "Ultimates"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Interdimensional portal creation",
      "Flight",
      "Enhanced speed"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/America_Chavez"
  },
  {
    "id": "f46k1h76-6a7b-9c8d-3e56-454647484a46",
    "name": "Nova",
    "alterEgo": [
      "Richard Rider",
      "Sam Alexander"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Nova Corps",
      "Avengers"
    ],
    "abilities": [
      "Nova Force energy manipulation",
      "Flight",
      "Superhuman strength and durability",
      "Energy projection"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Nova_(Richard_Rider)"
  },
  {
    "id": "a47l2i87-7b8c-0d9e-4f67-464748494b47",
    "name": "Sentry",
    "alterEgo": [
      "Robert Reynolds"
    ],
    "species": "Mutate",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Vast superhuman strength (million exploding suns)",
      "Flight",
      "Energy manipulation",
      "Regeneration",
      "Molecular manipulation"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Sentry_(Robert_Reynolds)"
  },
  {
    "id": "b48m3j98-8c9d-1e0f-5a78-4748494a4c48",
    "name": "Hyperion",
    "alterEgo": [
      "Marcus Milton"
    ],
    "species": "Eternal (Earth-712)",
    "teamAffiliations": [
      "Squadron Supreme",
      "Avengers"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Flight",
      "Atomic vision (energy beams)",
      "Enhanced senses"
    ],
    "alignment": "Lawful Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Hyperion_(Marvel_Comics)"
  },
  {
    "id": "c49n4k09-9d0e-2f1a-6b89-48494a4b4d49",
    "name": "Namor",
    "alterEgo": [
      "Namor McKenzie"
    ],
    "species": "Atlantean / Human hybrid",
    "teamAffiliations": [
      "Invaders",
      "Illuminati",
      "Defenders"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Aquatic adaptation",
      "Flight (ankle wings)",
      "Hydrokinesis"
    ],
    "alignment": "Lawful Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Namor"
  },
  {
    "id": "d50o5l10-0e1f-3a2b-7c90-494a4b4c4e50",
    "name": "Iron Fist",
    "alterEgo": [
      "Danny Rand"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Defenders",
      "Heroes for Hire"
    ],
    "abilities": [
      "Chi manipulation",
      "Iron Fist (focused chi strike)",
      "Master martial artist",
      "Enhanced durability"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Iron_Fist_(comics)"
  },
  {
    "id": "e51a6c21-1b2c-4d3e-8f01-505152535451",
    "name": "Luke Cage",
    "alterEgo": [
      "Carl Lucas"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [
      "Avengers",
      "Heroes for Hire",
      "Defenders"
    ],
    "abilities": [
      "Superhuman strength",
      "Unbreakable skin",
      "Enhanced durability",
      "Street-level combat expertise"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Luke_Cage"
  },
  {
    "id": "f52b7d32-2c3d-5e4f-9a12-515253545652",
    "name": "Jessica Jones",
    "alterEgo": [
      "Jessica Campbell Jones"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [
      "Avengers",
      "Defenders"
    ],
    "abilities": [
      "Superhuman strength",
      "Flight (limited)",
      "Enhanced durability",
      "Investigative skills"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Jessica_Jones"
  },
  {
    "id": "a53c8e43-3d4e-6f5a-0b23-525354555753",
    "name": "Elektra",
    "alterEgo": [
      "Elektra Natchios"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Hand"
    ],
    "abilities": [
      "Master martial artist",
      "Expert assassin",
      "Peak human agility and reflexes",
      "Sai weapon mastery"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Elektra_(character)"
  },
  {
    "id": "b54d9f54-4e5f-7a6b-1c34-535455565854",
    "name": "Kingpin",
    "alterEgo": [
      "Wilson Fisk"
    ],
    "species": "Human",
    "teamAffiliations": [],
    "abilities": [
      "Peak human strength",
      "Master strategist and crime lord",
      "Hand-to-hand combatant",
      "Extensive criminal network"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Kingpin_(character)"
  },
  {
    "id": "c55e0g65-5f6a-8b7c-2d45-545556575955",
    "name": "Bullseye",
    "alterEgo": [
      "Lester"
    ],
    "species": "Human",
    "teamAffiliations": [],
    "abilities": [
      "Perfect aim with any object",
      "Exceptional accuracy",
      "Hand-to-hand combat skills",
      "Psychopathic precision"
    ],
    "alignment": "Chaotic Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Bullseye_(character)"
  },
  {
    "id": "d56f1h76-6a7b-9c8d-3e56-555657585a56",
    "name": "Doctor Doom",
    "alterEgo": [
      "Victor Von Doom"
    ],
    "species": "Human",
    "teamAffiliations": [],
    "abilities": [
      "Genius-level intellect",
      "Master of science and sorcery",
      "Powered armor",
      "Energy projection",
      "Mystical knowledge"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Doctor_Doom"
  },
  {
    "id": "e57g2i87-7b8c-0d9e-4f67-565758595b57",
    "name": "Ultron",
    "alterEgo": [],
    "species": "Artificial intelligence",
    "teamAffiliations": [],
    "abilities": [
      "Advanced AI intelligence",
      "Adamantium body",
      "Energy blasts",
      "Self-repair and duplication",
      "Technopathy"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Ultron"
  },
  {
    "id": "f58h3j98-8c9d-1e0f-5a78-5758595a5c58",
    "name": "Red Skull",
    "alterEgo": [
      "Johann Schmidt"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Hydra"
    ],
    "abilities": [
      "Genius-level strategist",
      "Expert combatant",
      "Master manipulator",
      "Enhanced longevity (various versions)"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Red_Skull"
  },
  {
    "id": "a59i4k09-9d0e-2f1a-6b89-58595a5b5d59",
    "name": "Baron Zemo",
    "alterEgo": [
      "Helmut Zemo"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Thunderbolts",
      "Masters of Evil"
    ],
    "abilities": [
      "Master strategist",
      "Combat training",
      "Tactical leadership",
      "Enhanced durability (mask adhesion)"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Baron_Zemo"
  },
  {
    "id": "b60j5l10-0e1f-3a2b-7c90-595a5b5c5e60",
    "name": "Kang the Conqueror",
    "alterEgo": [
      "Nathaniel Richards"
    ],
    "species": "Human",
    "teamAffiliations": [],
    "abilities": [
      "Time travel technology",
      "Advanced future weaponry",
      "Genius-level intellect",
      "Temporal manipulation"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Kang_the_Conqueror"
  },
  {
    "id": "c61a6c21-1b2c-4d3e-8f01-606162636461",
    "name": "Apocalypse",
    "alterEgo": [
      "En Sabah Nur"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "Horsemen of Apocalypse"
    ],
    "abilities": [
      "Molecular manipulation",
      "Shape-shifting",
      "Superhuman strength and durability",
      "Regeneration",
      "Technopathy"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Apocalypse_(comics)"
  },
  {
    "id": "d62b7d32-2c3d-5e4f-9a12-616263646562",
    "name": "Mister Sinister",
    "alterEgo": [
      "Nathaniel Essex"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "Marauders"
    ],
    "abilities": [
      "Genetic manipulation",
      "Telepathy",
      "Telekinesis",
      "Regeneration",
      "Shapeshifting"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Mister_Sinister"
  },
  {
    "id": "e63c8e43-3d4e-6f5a-0b23-626364656663",
    "name": "Sabretooth",
    "alterEgo": [
      "Victor Creed"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "Brotherhood of Mutants",
      "Weapon X"
    ],
    "abilities": [
      "Enhanced strength and agility",
      "Healing factor",
      "Animal-like senses",
      "Claws and fangs",
      "Tracking skills"
    ],
    "alignment": "Chaotic Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Sabretooth_(comics)"
  },
  {
    "id": "f64d9f54-4e5f-7a6b-1c34-636465666764",
    "name": "Juggernaut",
    "alterEgo": [
      "Cain Marko"
    ],
    "species": "Human (mystically empowered)",
    "teamAffiliations": [
      "Brotherhood of Mutants"
    ],
    "abilities": [
      "Unstoppable momentum",
      "Superhuman strength",
      "Invulnerability",
      "Mystical empowerment (Cyttorak)"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Juggernaut_(character)"
  },
  {
    "id": "a65e0g65-5f6a-8b7c-2d45-646566676865",
    "name": "Emma Frost",
    "alterEgo": [
      "White Queen"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Hellfire Club"
    ],
    "abilities": [
      "Telepathy",
      "Diamond form (organic diamond body)",
      "Mind control",
      "Psychic defense"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Emma_Frost"
  },
  {
    "id": "b66f1h76-6a7b-9c8d-3e56-656667686966",
    "name": "Kitty Pryde",
    "alterEgo": [
      "Katherine Pryde",
      "Shadowcat"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Guardians of the Galaxy"
    ],
    "abilities": [
      "Phasing through solid matter",
      "Disruption of electronic systems",
      "Enhanced agility",
      "Combat training"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Kitty_Pryde"
  },
  {
    "id": "c67g2i87-7b8c-0d9e-4f67-666768696a67",
    "name": "Psylocke",
    "alterEgo": [
      "Elizabeth 'Betsy' Braddock"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "X-Force"
    ],
    "abilities": [
      "Telepathy",
      "Psychic blades",
      "Telekinesis",
      "Martial arts expertise"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Psylocke"
  },
  {
    "id": "d68h3j98-8c9d-1e0f-5a78-6768696a6b68",
    "name": "Bishop",
    "alterEgo": [
      "Lucas Bishop"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men"
    ],
    "abilities": [
      "Energy absorption and redirection",
      "Firearms expertise",
      "Enhanced strength and durability",
      "Time-travel knowledge"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Bishop_(comics)"
  },
  {
    "id": "e69i4k09-9d0e-2f1a-6b89-68696a6b6c69",
    "name": "Cable",
    "alterEgo": [
      "Nathan Summers"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Force",
      "X-Men"
    ],
    "abilities": [
      "Telepathy",
      "Telekinesis",
      "Cybernetic enhancements",
      "Time travel",
      "Weapons expertise"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Cable_(character)"
  },
  {
    "id": "f70j5l10-0e1f-3a2b-7c90-696a6b6c6d70",
    "name": "Domino",
    "alterEgo": [
      "Neena Thurman"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Force"
    ],
    "abilities": [
      "Probability manipulation (luck)",
      "Marksmanship",
      "Agility and reflexes",
      "Combat training"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Domino_(comics)"
  },
  {
    "id": "a71a6c21-1b2c-4d3e-8f01-707172737471",
    "name": "X-23",
    "alterEgo": [
      "Laura Kinney",
      "Wolverine"
    ],
    "species": "Mutant clone",
    "teamAffiliations": [
      "X-Men",
      "X-Force"
    ],
    "abilities": [
      "Regenerative healing factor",
      "Adamantium claws (hands and feet)",
      "Enhanced senses",
      "Superhuman agility and strength",
      "Expert combatant"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/X-23"
  },
  {
    "id": "b72b7d32-2c3d-5e4f-9a12-717273747572",
    "name": "Dazzler",
    "alterEgo": [
      "Alison Blaire"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men"
    ],
    "abilities": [
      "Sound-to-light energy conversion",
      "Light projection (lasers, bursts)",
      "Enhanced durability",
      "Singing talent"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Dazzler_(Marvel_Comics)"
  },
  {
    "id": "c73c8e43-3d4e-6f5a-0b23-727374757673",
    "name": "Polaris",
    "alterEgo": [
      "Lorna Dane"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "X-Factor"
    ],
    "abilities": [
      "Magnetic field manipulation",
      "Flight",
      "Energy projection",
      "Electromagnetic control"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Polaris_(Marvel_Comics)"
  },
  {
    "id": "d74d9f54-4e5f-7a6b-1c34-737475767774",
    "name": "Havok",
    "alterEgo": [
      "Alex Summers"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "X-Factor"
    ],
    "abilities": [
      "Plasma energy absorption",
      "Energy blasts",
      "Radiation immunity",
      "Energy manipulation"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Havok_(comics)"
  },
  {
    "id": "e75e0g65-5f6a-8b7c-2d45-747576777875",
    "name": "Sunfire",
    "alterEgo": [
      "Shiro Yoshida"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "Big Hero 6"
    ],
    "abilities": [
      "Solar radiation absorption",
      "Plasma energy projection",
      "Flight",
      "Heat generation"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Sunfire_(comics)"
  },
  {
    "id": "f76f1h76-6a7b-9c8d-3e56-757677787976",
    "name": "Warlock",
    "alterEgo": [],
    "species": "Technarch",
    "teamAffiliations": [
      "New Mutants",
      "X-Men"
    ],
    "abilities": [
      "Shape-shifting techno-organic body",
      "Technopathy",
      "Energy absorption",
      "Self-repair"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Warlock_(New_Mutants)"
  },
  {
    "id": "a77g2i87-7b8c-0d9e-4f67-767778797a77",
    "name": "Magik",
    "alterEgo": [
      "Illyana Rasputina"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men",
      "New Mutants"
    ],
    "abilities": [
      "Teleportation via stepping discs",
      "Sorcery",
      "Soul Sword manifestation",
      "Demonic magic resistance"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Magik_(Illyana_Rasputina)"
  },
  {
    "id": "b78h3j98-8c9d-1e0f-5a78-7778797a7b78",
    "name": "Forge",
    "alterEgo": [],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Men"
    ],
    "abilities": [
      "Intuitive genius for invention",
      "Engineering mastery",
      "Weapons design",
      "Technological innovation"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Forge_(comics)"
  },
  {
    "id": "c79i4k09-9d0e-2f1a-6b89-78797a7b7c79",
    "name": "Multiple Man",
    "alterEgo": [
      "Jamie Madrox"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "X-Factor"
    ],
    "abilities": [
      "Duplication of self upon impact",
      "Shared knowledge across duplicates",
      "Enhanced reflexes",
      "Investigative skills"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Multiple_Man"
  },
  {
    "id": "d80j5l10-0e1f-3a2b-7c90-797a7b7c7d80",
    "name": "Quicksilver",
    "alterEgo": [
      "Pietro Maximoff"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "Avengers",
      "X-Men"
    ],
    "abilities": [
      "Superhuman speed",
      "Accelerated perception",
      "Enhanced metabolism",
      "Rapid movement combat"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Quicksilver_(Marvel_Comics)"
  },
  {
    "id": "e81a6c21-1b2c-4d3e-8f01-808182838481",
    "name": "Scarlet Spider",
    "alterEgo": [
      "Ben Reilly",
      "Kaine Parker"
    ],
    "species": "Human clone",
    "teamAffiliations": [
      "New Warriors"
    ],
    "abilities": [
      "Wall-crawling",
      "Spider-sense",
      "Superhuman strength and agility",
      "Web-shooters",
      "Enhanced reflexes"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Scarlet_Spider"
  },
  {
    "id": "f82b7d32-2c3d-5e4f-9a12-818283848582",
    "name": "Spider-Woman",
    "alterEgo": [
      "Jessica Drew"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Avengers",
      "S.H.I.E.L.D."
    ],
    "abilities": [
      "Superhuman strength and agility",
      "Wall-crawling",
      "Venom blasts (bio-electric energy)",
      "Flight via gliding",
      "Pheromone manipulation"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Spider-Woman_(Jessica_Drew)"
  },
  {
    "id": "a83c8e43-3d4e-6f5a-0b23-828384858683",
    "name": "Silk",
    "alterEgo": [
      "Cindy Moon"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Agents of Atlas"
    ],
    "abilities": [
      "Organic web generation",
      "Enhanced spider-sense",
      "Superhuman agility",
      "Wall-crawling",
      "Accelerated reflexes"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Silk_(comics)"
  },
  {
    "id": "b84d9f54-4e5f-7a6b-1c34-838485868784",
    "name": "Spider-Gwen",
    "alterEgo": [
      "Gwen Stacy",
      "Ghost-Spider"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Web Warriors"
    ],
    "abilities": [
      "Wall-crawling",
      "Spider-sense",
      "Superhuman agility and strength",
      "Web-shooters",
      "Interdimensional travel (later versions)"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Spider-Woman_(Gwen_Stacy)"
  },
  {
    "id": "c85e0g65-5f6a-8b7c-2d45-848586878885",
    "name": "Venom",
    "alterEgo": [
      "Eddie Brock",
      "Flash Thompson",
      "Mac Gargan"
    ],
    "species": "Klyntar symbiote",
    "teamAffiliations": [
      "Guardians of the Galaxy",
      "Thunderbolts"
    ],
    "abilities": [
      "Symbiote-enhanced strength and durability",
      "Shape-shifting and camouflage",
      "Web-like tendrils",
      "Resistance to Spider-Man's spider-sense",
      "Regeneration"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Venom_(character)"
  },
  {
    "id": "d86f1h76-6a7b-9c8d-3e56-858687888986",
    "name": "Carnage",
    "alterEgo": [
      "Cletus Kasady"
    ],
    "species": "Klyntar symbiote",
    "teamAffiliations": [],
    "abilities": [
      "Symbiote shape-shifting",
      "Enhanced strength and agility",
      "Weaponized tendrils",
      "Regeneration",
      "Psychotic unpredictability"
    ],
    "alignment": "Chaotic Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Carnage_(character)"
  },
  {
    "id": "e87g2i87-7b8c-0d9e-4f67-868788898a87",
    "name": "Morbius",
    "alterEgo": [
      "Michael Morbius"
    ],
    "species": "Living vampire",
    "teamAffiliations": [],
    "abilities": [
      "Superhuman strength and speed",
      "Flight",
      "Accelerated healing",
      "Vampiric life-force absorption",
      "Enhanced senses"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Morbius"
  },
  {
    "id": "f88h3j98-8c9d-1e0f-5a78-8788898a8b88",
    "name": "Kraven the Hunter",
    "alterEgo": [
      "Sergei Kravinoff"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [],
    "abilities": [
      "Enhanced strength and reflexes (herbal serum)",
      "Master hunter and tracker",
      "Combat expertise",
      "Animalistic instincts"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Kraven_the_Hunter"
  },
  {
    "id": "a89i4k09-9d0e-2f1a-6b89-88898a8b8c89",
    "name": "Vulture",
    "alterEgo": [
      "Adrian Toomes"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Sinister Six"
    ],
    "abilities": [
      "Flight via wing harness",
      "Enhanced strength",
      "Energy-draining technology",
      "Aerial combat"
    ],
    "alignment": "Neutral Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Vulture_(Marvel_Comics)"
  },
  {
    "id": "b90j5l10-0e1f-3a2b-7c90-898a8b8c8d90",
    "name": "Mysterio",
    "alterEgo": [
      "Quentin Beck"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Sinister Six"
    ],
    "abilities": [
      "Illusion technology",
      "Special effects expertise",
      "Hypnosis",
      "Chemical warfare (hallucinogens)",
      "Strategic deception"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Mysterio"
  },
  {
    "id": "c91a6c21-1b2c-4d3e-8f01-909192939491",
    "name": "Sandman",
    "alterEgo": [
      "William Baker",
      "Flint Marko"
    ],
    "species": "Mutate",
    "teamAffiliations": [
      "Sinister Six",
      "Avengers"
    ],
    "abilities": [
      "Body composed of sand",
      "Shape-shifting",
      "Size alteration",
      "Regeneration",
      "Density control"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Sandman_(Marvel_Comics)"
  },
  {
    "id": "d92b7d32-2c3d-5e4f-9a12-919293949592",
    "name": "Lizard",
    "alterEgo": [
      "Curt Connors"
    ],
    "species": "Human mutate",
    "teamAffiliations": [],
    "abilities": [
      "Superhuman strength and regeneration",
      "Reptilian physiology",
      "Claws and tail combat",
      "Wall-crawling",
      "Enhanced senses"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Lizard_(character)"
  },
  {
    "id": "e93c8e43-3d4e-6f5a-0b23-929394959693",
    "name": "Electro",
    "alterEgo": [
      "Max Dillon"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Sinister Six"
    ],
    "abilities": [
      "Electricity manipulation",
      "Energy projection",
      "Transformation into living electricity",
      "Electrokinesis",
      "Power absorption"
    ],
    "alignment": "Neutral Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Electro_(Marvel_Comics)"
  },
  {
    "id": "f94d9f54-4e5f-7a6b-1c34-939495969794",
    "name": "Rhino",
    "alterEgo": [
      "Aleksei Sytsevich"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [
      "Sinister Six"
    ],
    "abilities": [
      "Superhuman strength",
      "Bulletproof hide",
      "Enhanced durability",
      "Charging attacks"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Rhino_(character)"
  },
  {
    "id": "a95e0g65-5f6a-8b7c-2d45-949596979895",
    "name": "Shocker",
    "alterEgo": [
      "Herman Schultz"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Sinister Six"
    ],
    "abilities": [
      "Vibro-shock gauntlets",
      "Energy blasts",
      "Shockwave generation",
      "Engineering skills"
    ],
    "alignment": "Neutral Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Shocker_(character)"
  },
  {
    "id": "b96f1h76-6a7b-9c8d-3e56-959697989996",
    "name": "Black Cat",
    "alterEgo": [
      "Felicia Hardy"
    ],
    "species": "Human",
    "teamAffiliations": [],
    "abilities": [
      "Probability manipulation (bad luck field)",
      "Expert thief",
      "Acrobatics and agility",
      "Martial arts training"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Black_Cat_(Marvel_Comics)"
  },
  {
    "id": "c97g2i87-7b8c-0d9e-4f67-969798999a97",
    "name": "Silver Sable",
    "alterEgo": [
      "Silver Sablinova"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Wild Pack"
    ],
    "abilities": [
      "Expert mercenary leadership",
      "Marksmanship",
      "Tactical strategy",
      "Combat training"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Silver_Sable"
  },
  {
    "id": "d98h3j98-8c9d-1e0f-5a78-9798999a9b98",
    "name": "Taskmaster",
    "alterEgo": [
      "Tony Masters"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Thunderbolts"
    ],
    "abilities": [
      "Photographic reflexes",
      "Ability to mimic any fighting style",
      "Weapons mastery",
      "Tactical combat expertise"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Taskmaster_(character)"
  },
  {
    "id": "e99i4k09-9d0e-2f1a-6b89-98999a9b9c99",
    "name": "MODOK",
    "alterEgo": [
      "George Tarleton"
    ],
    "species": "Mutate",
    "teamAffiliations": [
      "A.I.M."
    ],
    "abilities": [
      "Genius-level intellect",
      "Psionic abilities",
      "Mental blasts",
      "Hovering mobility device",
      "Technological control"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/MODOK"
  },
  {
    "id": "f100j5l10-0e1f-3a2b-7c90-999a9b9c9d100",
    "name": "Arnim Zola",
    "alterEgo": [],
    "species": "Human (digitized consciousness)",
    "teamAffiliations": [
      "Hydra"
    ],
    "abilities": [
      "Transferred consciousness into machines",
      "Genetic engineering",
      "Cloning",
      "Advanced robotics"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Arnim_Zola"
  },
  {
    "id": "a101a6c2-1b2c-4d3e-8f01-a1a2a3a4a101",
    "name": "Abomination",
    "alterEgo": [
      "Emil Blonsky"
    ],
    "species": "Human mutate",
    "teamAffiliations": [],
    "abilities": [
      "Superhuman strength exceeding Hulk (base level)",
      "Enhanced durability",
      "Regeneration",
      "Gamma radiation emission",
      "Extended lifespan"
    ],
    "alignment": "Chaotic Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Abomination_(character)"
  },
  {
    "id": "b102b7d3-2c3d-5e4f-9a12-b1b2b3b4b102",
    "name": "Absorbing Man",
    "alterEgo": [
      "Carl 'Crusher' Creel"
    ],
    "species": "Human (mystically enhanced)",
    "teamAffiliations": [],
    "abilities": [
      "Absorption of properties of any material touched",
      "Shape alteration",
      "Superhuman strength",
      "Durability matching absorbed substance"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Absorbing_Man"
  },
  {
    "id": "c103c8e4-3d4e-6f5a-0b23-c1c2c3c4c103",
    "name": "Leader",
    "alterEgo": [
      "Samuel Sterns"
    ],
    "species": "Human mutate",
    "teamAffiliations": [],
    "abilities": [
      "Superhuman intelligence",
      "Gamma radiation intellect enhancement",
      "Telepathy",
      "Strategic planning"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Leader_(character)"
  },
  {
    "id": "d104d9f5-4e5f-7a6b-1c34-d1d2d3d4d104",
    "name": "Beta Ray Bill",
    "alterEgo": [],
    "species": "Korbinite",
    "teamAffiliations": [
      "Thor Corps"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Stormbreaker hammer control",
      "Weather manipulation",
      "Energy projection",
      "Flight"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Beta_Ray_Bill"
  },
  {
    "id": "e105e0g6-5f6a-8b7c-2d45-e1e2e3e4e105",
    "name": "Heimdall",
    "alterEgo": [],
    "species": "Asgardian",
    "teamAffiliations": [],
    "abilities": [
      "Superhuman strength and durability",
      "Near-omniscient perception (can see across realms)",
      "Enhanced senses",
      "Guardian of Bifrost"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Heimdall_(character)"
  },
  {
    "id": "f106f1h7-6a7b-9c8d-3e56-f1f2f3f4f106",
    "name": "Odin",
    "alterEgo": [
      "Odin Borson"
    ],
    "species": "Asgardian",
    "teamAffiliations": [],
    "abilities": [
      "Odinforce (vast cosmic power)",
      "Superhuman strength and durability",
      "Reality manipulation",
      "Energy projection",
      "Wisdom and magic"
    ],
    "alignment": "Lawful Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Odin_(Marvel_Comics)"
  },
  {
    "id": "a107g2i8-7b8c-0d9e-4f67-a1a2a3a4a107",
    "name": "Hela",
    "alterEgo": [],
    "species": "Asgardian",
    "teamAffiliations": [],
    "abilities": [
      "Death manipulation",
      "Superhuman strength and durability",
      "Necromancy",
      "Energy projection",
      "Immortality"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Hela_(character)"
  },
  {
    "id": "b108h3j9-8c9d-1e0f-5a78-b1b2b3b4b108",
    "name": "Sif",
    "alterEgo": [
      "Lady Sif"
    ],
    "species": "Asgardian",
    "teamAffiliations": [],
    "abilities": [
      "Superhuman strength and durability",
      "Master warrior",
      "Swordsmanship",
      "Combat expertise"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Sif_(Marvel_Comics)"
  },
  {
    "id": "c109i4k0-9d0e-2f1a-6b89-c1c2c3c4c109",
    "name": "Frigga",
    "alterEgo": [],
    "species": "Asgardian",
    "teamAffiliations": [],
    "abilities": [
      "Asgardian magic",
      "Precognition",
      "Superhuman durability",
      "Mystical knowledge"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Frigga_(character)"
  },
  {
    "id": "d110j5l1-0e1f-3a2b-7c90-d1d2d3d4d110",
    "name": "Malekith",
    "alterEgo": [
      "Malekith the Accursed"
    ],
    "species": "Dark Elf",
    "teamAffiliations": [],
    "abilities": [
      "Dark magic manipulation",
      "Illusion casting",
      "Shape-shifting",
      "Enhanced durability"
    ],
    "alignment": "Chaotic Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Malekith_the_Accursed"
  },
  {
    "id": "e111a6c2-1b2c-4d3e-8f01-e1e2e3e4e111",
    "name": "Star-Lord",
    "alterEgo": [
      "Peter Quill"
    ],
    "species": "Human / Celestial hybrid",
    "teamAffiliations": [
      "Guardians of the Galaxy"
    ],
    "abilities": [
      "Expert pilot",
      "Skilled marksman",
      "Elemental blasters",
      "Tactical leadership",
      "Enhanced durability (Celestial heritage in some versions)"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Star-Lord"
  },
  {
    "id": "f112b7d3-2c3d-5e4f-9a12-f1f2f3f4f112",
    "name": "Gamora",
    "alterEgo": [],
    "species": "Zen-Whoberi",
    "teamAffiliations": [
      "Guardians of the Galaxy"
    ],
    "abilities": [
      "Superhuman strength and agility",
      "Master assassin",
      "Regeneration",
      "Weapons mastery",
      "Enhanced durability"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Gamora"
  },
  {
    "id": "a113c8e4-3d4e-6f5a-0b23-a1a2a3a4a113",
    "name": "Drax the Destroyer",
    "alterEgo": [
      "Arthur Douglas"
    ],
    "species": "Altered human",
    "teamAffiliations": [
      "Guardians of the Galaxy"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Energy projection (varies by version)",
      "Enhanced resilience",
      "Combat expertise"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Drax_the_Destroyer"
  },
  {
    "id": "b114d9f5-4e5f-7a6b-1c34-b1b2b3b4b114",
    "name": "Rocket Raccoon",
    "alterEgo": [],
    "species": "Genetically modified raccoon",
    "teamAffiliations": [
      "Guardians of the Galaxy"
    ],
    "abilities": [
      "Genius-level intellect",
      "Weapons and explosives expertise",
      "Marksmanship",
      "Tactical strategy"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Rocket_Raccoon"
  },
  {
    "id": "c115e0g6-5f6a-8b7c-2d45-c1c2c3c4c115",
    "name": "Groot",
    "alterEgo": [],
    "species": "Flora colossus",
    "teamAffiliations": [
      "Guardians of the Galaxy"
    ],
    "abilities": [
      "Regeneration",
      "Body growth and extension",
      "Superhuman strength",
      "Control over plant matter"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Groot"
  },
  {
    "id": "d116f1h7-6a7b-9c8d-3e56-d1d2d3d4d116",
    "name": "Nebula",
    "alterEgo": [],
    "species": "Luphomoid",
    "teamAffiliations": [
      "Guardians of the Galaxy"
    ],
    "abilities": [
      "Cybernetic enhancements",
      "Superhuman strength",
      "Durability",
      "Combat skills",
      "Regeneration"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Nebula_(Marvel_Comics)"
  },
  {
    "id": "e117g2i8-7b8c-0d9e-4f67-e1e2e3e4e117",
    "name": "Mantis",
    "alterEgo": [],
    "species": "Human / Kree hybrid (varies by version)",
    "teamAffiliations": [
      "Guardians of the Galaxy",
      "Avengers"
    ],
    "abilities": [
      "Empathy and emotion manipulation",
      "Martial arts mastery",
      "Precognition (in some versions)",
      "Energy awareness"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Mantis_(Marvel_Comics)"
  },
  {
    "id": "f118h3j9-8c9d-1e0f-5a78-f1f2f3f4f118",
    "name": "Adam Warlock",
    "alterEgo": [],
    "species": "Artificially created human",
    "teamAffiliations": [
      "Guardians of the Galaxy",
      "Infinity Watch"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Energy manipulation",
      "Regeneration",
      "Soul Gem usage (Infinity Gem)",
      "Cosmic awareness"
    ],
    "alignment": "Lawful Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Adam_Warlock"
  },
  {
    "id": "a119i4k0-9d0e-2f1a-6b89-a1a2a3a4a119",
    "name": "Thanos",
    "alterEgo": [],
    "species": "Eternal / Deviant hybrid",
    "teamAffiliations": [],
    "abilities": [
      "Superhuman strength and durability",
      "Genius-level intellect",
      "Energy and matter manipulation",
      "Master strategist",
      "Infinity Gauntlet usage"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Thanos"
  },
  {
    "id": "b120j5l1-0e1f-3a2b-7c90-b1b2b3b4b120",
    "name": "Ronan the Accuser",
    "alterEgo": [],
    "species": "Kree",
    "teamAffiliations": [
      "Kree Empire"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Universal Weapon (cosmic hammer)",
      "Energy manipulation",
      "Flight"
    ],
    "alignment": "Lawful Evil",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Ronan_the_Accuser"
  },
  {
    "id": "c121a6c2-1b2c-4d3e-8f01-c1c2c3c4c121",
    "name": "Black Bolt",
    "alterEgo": [
      "Blackagar Boltagon"
    ],
    "species": "Inhuman",
    "teamAffiliations": [
      "Inhumans",
      "Illuminati"
    ],
    "abilities": [
      "Hypersonic voice capable of massive destruction",
      "Flight",
      "Superhuman strength and durability",
      "Energy manipulation"
    ],
    "alignment": "Lawful Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Black_Bolt"
  },
  {
    "id": "d122b7d3-2c3d-5e4f-9a12-d1d2d3d4d122",
    "name": "Medusa",
    "alterEgo": [
      "Medusalith Amaquelin"
    ],
    "species": "Inhuman",
    "teamAffiliations": [
      "Inhumans"
    ],
    "abilities": [
      "Prehensile hair control",
      "Superhuman strength",
      "Durability",
      "Enhanced reflexes"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Medusa_(comics)"
  },
  {
    "id": "e123c8e4-3d4e-6f5a-0b23-e1e2e3e4e123",
    "name": "Crystal",
    "alterEgo": [
      "Crystalia Amaquelin"
    ],
    "species": "Inhuman",
    "teamAffiliations": [
      "Inhumans",
      "Avengers"
    ],
    "abilities": [
      "Elemental manipulation (earth, air, fire, water)",
      "Flight",
      "Energy projection",
      "Environmental control"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Crystal_(comics)"
  },
  {
    "id": "f124d9f5-4e5f-7a6b-1c34-f1f2f3f4f124",
    "name": "Karnak",
    "alterEgo": [],
    "species": "Inhuman",
    "teamAffiliations": [
      "Inhumans"
    ],
    "abilities": [
      "Ability to perceive flaws in all things",
      "Master martial artist",
      "Enhanced agility",
      "Tactical analysis"
    ],
    "alignment": "Lawful Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Karnak_(comics)"
  },
  {
    "id": "a125e0g6-5f6a-8b7c-2d45-a1a2a3a4a125",
    "name": "Gorgon",
    "alterEgo": [],
    "species": "Inhuman",
    "teamAffiliations": [
      "Inhumans"
    ],
    "abilities": [
      "Seismic shockwave generation through stomping",
      "Superhuman strength",
      "Enhanced durability",
      "Hooved legs for impact force"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Gorgon_(Inhuman)"
  },
  {
    "id": "b126f1h7-6a7b-9c8d-3e56-b1b2b3b4b126",
    "name": "Lockjaw",
    "alterEgo": [],
    "species": "Inhuman (canine)",
    "teamAffiliations": [
      "Inhumans"
    ],
    "abilities": [
      "Teleportation across vast distances",
      "Superhuman strength",
      "Durability",
      "Spatial manipulation"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Lockjaw_(comics)"
  },
  {
    "id": "c127g2i8-7b8c-0d9e-4f67-c1c2c3c4c127",
    "name": "Quake",
    "alterEgo": [
      "Daisy Johnson"
    ],
    "species": "Inhuman",
    "teamAffiliations": [
      "S.H.I.E.L.D.",
      "Avengers"
    ],
    "abilities": [
      "Seismic vibration manipulation",
      "Earthquake generation",
      "Shockwave control",
      "Espionage training"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Daisy_Johnson"
  },
  {
    "id": "d128h3j9-8c9d-1e0f-5a78-d1d2d3d4d128",
    "name": "Mockingbird",
    "alterEgo": [
      "Bobbi Morse"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Avengers",
      "S.H.I.E.L.D."
    ],
    "abilities": [
      "Expert martial artist",
      "Acrobatics",
      "Weapon proficiency (batons)",
      "Espionage skills"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Mockingbird_(Marvel_Comics)"
  },
  {
    "id": "e129i4k0-9d0e-2f1a-6b89-e1e2e3e4e129",
    "name": "Maria Hill",
    "alterEgo": [],
    "species": "Human",
    "teamAffiliations": [
      "S.H.I.E.L.D.",
      "Avengers"
    ],
    "abilities": [
      "Expert tactician",
      "Espionage and intelligence",
      "Leadership",
      "Firearms training"
    ],
    "alignment": "Lawful Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Maria_Hill"
  },
  {
    "id": "f130j5l1-0e1f-3a2b-7c90-f1f2f3f4f130",
    "name": "Phil Coulson",
    "alterEgo": [
      "Phillip J. Coulson"
    ],
    "species": "Human",
    "teamAffiliations": [
      "S.H.I.E.L.D."
    ],
    "abilities": [
      "Espionage expertise",
      "Firearms proficiency",
      "Tactical planning",
      "Leadership"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Phil_Coulson"
  },
  {
    "id": "a131a6c2-1b2c-4d3e-8f01-a1a2a3a4a131",
    "name": "Howard the Duck",
    "alterEgo": [],
    "species": "Anthropomorphic duck",
    "teamAffiliations": [],
    "abilities": [
      "Anthropomorphic intelligence",
      "Skilled detective (in some storylines)",
      "Combat pragmatism",
      "Satirical awareness"
    ],
    "alignment": "Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Howard_the_Duck"
  },
  {
    "id": "b132b7d3-2c3d-5e4f-9a12-b1b2b3b4b132",
    "name": "Squirrel Girl",
    "alterEgo": [
      "Doreen Green"
    ],
    "species": "Human (mutate)",
    "teamAffiliations": [
      "Avengers",
      "Great Lakes Avengers"
    ],
    "abilities": [
      "Proportional strength and agility of a squirrel",
      "Communication with squirrels",
      "Enhanced reflexes",
      "Unbeatable combat track record (meta-humor)"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Squirrel_Girl"
  },
  {
    "id": "d134d9f5-4e5f-7a6b-1c34-d1d2d3d4d134",
    "name": "Spider-Man 2099",
    "alterEgo": [
      "Miguel O'Hara"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Spider-Army"
    ],
    "abilities": [
      "Enhanced strength and agility",
      "Claws and fangs",
      "Wall-crawling",
      "Accelerated healing",
      "Organic webbing"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Miguel_O'Hara"
  },
  {
    "id": "e135e0g6-5f6a-8b7c-2d45-e1e2e3e4e135",
    "name": "Ironheart",
    "alterEgo": [
      "Riri Williams"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Champions"
    ],
    "abilities": [
      "Genius-level intellect",
      "Advanced powered armor suit",
      "Flight",
      "Energy repulsors",
      "Engineering expertise"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Riri_Williams"
  },
  {
    "id": "f136f1h7-6a7b-9c8d-3e56-f1f2f3f4f136",
    "name": "Blue Marvel",
    "alterEgo": [
      "Adam Brashear"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Ultimates",
      "Avengers"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Anti-matter energy manipulation",
      "Flight",
      "Enhanced intellect",
      "Energy absorption"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Blue_Marvel"
  },
  {
    "id": "a137g2i8-7b8c-0d9e-4f67-a1a2a3a4a137",
    "name": "Spectrum",
    "alterEgo": [
      "Monica Rambeau"
    ],
    "species": "Human mutate",
    "teamAffiliations": [
      "Avengers"
    ],
    "abilities": [
      "Transformation into any form of energy",
      "Flight at light speed",
      "Energy projection",
      "Intangibility"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Monica_Rambeau"
  },
  {
    "id": "b138h3j9-8c9d-1e0f-5a78-b1b2b3b4b138",
    "name": "Wiccan",
    "alterEgo": [
      "Billy Kaplan",
      "William Maximoff"
    ],
    "species": "Human (magically empowered)",
    "teamAffiliations": [
      "Young Avengers"
    ],
    "abilities": [
      "Reality warping",
      "Spellcasting",
      "Energy manipulation",
      "Flight",
      "Telekinesis"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Wiccan_(character)"
  },
  {
    "id": "c139i4k0-9d0e-2f1a-6b89-c1c2c3c4c139",
    "name": "Hulkling",
    "alterEgo": [
      "Teddy Altman"
    ],
    "species": "Kree / Skrull hybrid",
    "teamAffiliations": [
      "Young Avengers"
    ],
    "abilities": [
      "Shape-shifting",
      "Superhuman strength and durability",
      "Flight",
      "Healing factor"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Hulkling"
  },
  {
    "id": "d140j5l1-0e1f-3a2b-7c90-d1d2d3d4d140",
    "name": "Speed",
    "alterEgo": [
      "Tommy Shepherd"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [
      "Young Avengers"
    ],
    "abilities": [
      "Superhuman speed",
      "Accelerated perception",
      "Rapid metabolism",
      "Enhanced reflexes"
    ],
    "alignment": "Chaotic Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Speed_(character)"
  },
  {
    "id": "e141a6c2-1b2c-4d3e-8f01-e1e2e3e4e141",
    "name": "Patriot",
    "alterEgo": [
      "Eli Bradley"
    ],
    "species": "Human (enhanced)",
    "teamAffiliations": [
      "Young Avengers"
    ],
    "abilities": [
      "Enhanced strength and agility",
      "Combat training",
      "Athleticism",
      "Leadership"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Patriot_(comics)"
  },
  {
    "id": "a143c8e4-3d4e-6f5a-0b23-a1a2a3a4a143",
    "name": "Stature",
    "alterEgo": [
      "Cassie Lang"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Young Avengers"
    ],
    "abilities": [
      "Size manipulation",
      "Superhuman strength when enlarged",
      "Enhanced durability",
      "Combat training"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Cassie_Lang"
  },
  {
    "id": "b144d9f5-4e5f-7a6b-1c34-b1b2b3b4b144",
    "name": "Kid Loki",
    "alterEgo": [
      "Loki (reincarnated form)"
    ],
    "species": "Asgardian",
    "teamAffiliations": [
      "Young Avengers"
    ],
    "abilities": [
      "Illusion casting",
      "Magic manipulation",
      "Shape-shifting",
      "Enhanced intelligence"
    ],
    "alignment": "Chaotic Neutral",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Loki_(Marvel_Comics)"
  },
  {
    "id": "c145e0g6-5f6a-8b7c-2d45-c1c2c3c4c145",
    "name": "Prodigy",
    "alterEgo": [
      "David Alleyne"
    ],
    "species": "Mutant",
    "teamAffiliations": [
      "Young Avengers",
      "X-Men"
    ],
    "abilities": [
      "Knowledge and skill absorption from nearby minds",
      "Genius-level intellect (temporary)",
      "Strategic thinking",
      "Combat adaptability"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Prodigy_(David_Alleyne)"
  },
  {
    "id": "d146f1h7-6a7b-9c8d-3e56-d1d2d3d4d146",
    "name": "Amadeus Cho",
    "alterEgo": [
      "Brawn",
      "Totally Awesome Hulk"
    ],
    "species": "Human",
    "teamAffiliations": [
      "Champions",
      "Avengers"
    ],
    "abilities": [
      "Genius-level intellect",
      "Hulk transformation",
      "Superhuman strength and durability",
      "Regeneration"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Amadeus_Cho"
  },
  {
    "id": "e147g2i8-7b8c-0d9e-4f67-e1e2e3e4e147",
    "name": "White Tiger",
    "alterEgo": [
      "Ava Ayala"
    ],
    "species": "Human (mystically empowered)",
    "teamAffiliations": [
      "Avengers Academy"
    ],
    "abilities": [
      "Enhanced strength, speed, and agility",
      "Mystical amulet empowerment",
      "Martial arts",
      "Heightened senses"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/White_Tiger_(Ava_Ayala)"
  },
  {
    "id": "f148h3j9-8c9d-1e0f-5a78-f1f2f3f4f148",
    "name": "Darkhawk",
    "alterEgo": [
      "Christopher Powell"
    ],
    "species": "Human / android hybrid",
    "teamAffiliations": [
      "New Warriors"
    ],
    "abilities": [
      "Superhuman strength and durability",
      "Flight",
      "Energy projection",
      "Switching consciousness with android body"
    ],
    "alignment": "Neutral Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Darkhawk"
  },
  {
    "id": "a149i4k0-9d0e-2f1a-6b89-a1a2a3a4a149",
    "name": "Sleepwalker",
    "alterEgo": [
      "Rick Sheridan (host)"
    ],
    "species": "Extra-dimensional being",
    "teamAffiliations": [],
    "abilities": [
      "Warping reality within dream dimension",
      "Flight",
      "Energy projection",
      "Shape-shifting",
      "Dream manipulation"
    ],
    "alignment": "Lawful Good",
    "sourceUrl": "https://en.wikipedia.org/api/rest_v1/page/summary/Sleepwalker_(comics)"
  },
  {
    "id": "b150j5l1-0e1f-3a2b-7c90-b1b2b3b4b150",
    "name": "Man-Thing",
    "alterEgo": [
      "Theodore 'Ted' Sallis"
    ],
    "species": "Plant-based creature",
    "teamAffiliations": [],
    "abilities": [
      "Empathic awareness",
      "Burning touch triggered by fear",
      "Regeneration",
      "Interdimensional nexus guardian",
      "Superhuman strength"
    ],
    "alignment": "Neutral"
  },
  {
    "id": "7f3a2c91-6b4d-4e8a-9c2f-1d5e8a7b3c01",
    "name": "Mister Fantastic",
    "alterEgo": [
      "Reed Richards"
    ],
    "species": "Human (cosmically mutated)",
    "teamAffiliations": [
      "Fantastic Four",
      "Future Foundation",
      "Illuminati"
    ],
    "abilities": [
      "Genius-level intellect",
      "Extreme bodily elasticity and malleability",
      "Ability to stretch, reshape, flatten, and elongate his body",
      "Resistance to physical injury",
      "Advanced scientific and engineering expertise"
    ],
    "alignment": "Lawful Good"
  },
  {
    "id": "2a8e5d73-9c1f-4b6a-8d3e-7f2c5a9b4e02",
    "name": "Invisible Woman",
    "alterEgo": [
      "Susan Storm Richards",
      "Sue Storm"
    ],
    "species": "Human (cosmically mutated)",
    "teamAffiliations": [
      "Fantastic Four",
      "Future Foundation",
      "Avengers"
    ],
    "abilities": [
      "Invisibility",
      "Ability to render other people and objects invisible",
      "Invisible force-field generation",
      "Force-field shaping into shields, platforms, and constructs",
      "Force-field projection and manipulation"
    ],
    "alignment": "Lawful Good"
  },
  {
    "id": "9c4b1e82-3f7a-4d5c-8b6e-2a9f5c1d4e03",
    "name": "Human Torch",
    "alterEgo": [
      "Johnny Storm",
      "Jonathan Lowell Spencer Storm"
    ],
    "species": "Human (cosmically mutated)",
    "teamAffiliations": [
      "Fantastic Four",
      "Avengers",
      "Future Foundation"
    ],
    "abilities": [
      "Pyrokinesis",
      "Full-body flame transformation",
      "Flight",
      "Heat and fire generation",
      "Fire and extreme-heat immunity",
      "Thermal energy absorption and projection",
      "Nova flame: extremely high-temperature flame generation"
    ],
    "alignment": "Lawful Good"
  },
  {
    "id": "5d8a2f6c-1b9e-4a7d-8c3f-6e2b9a5d4f04",
    "name": "The Thing",
    "alterEgo": [
      "Benjamin Jacob Grimm",
      "Ben Grimm"
    ],
    "species": "Human (cosmically mutated)",
    "teamAffiliations": [
      "Fantastic Four",
      "Future Foundation",
      "Avengers",
      "West Coast Avengers"
    ],
    "abilities": [
      "Superhuman strength",
      "Superhuman durability",
      "Enhanced stamina and endurance",
      "Rock-like body providing exceptional protection",
      "Skilled hand-to-hand combatant",
      "Experienced military pilot"
    ],
    "alignment": "Lawful Good"
  }
]
$json$)::jsonb) as imported(entry)
where jsonb_typeof(entry) = 'object'
on conflict (id) do update set
  name = excluded.name,
  alter_ego = excluded.alter_ego,
  species = excluded.species,
  team_affiliations = excluded.team_affiliations,
  abilities = excluded.abilities,
  alignment = excluded.alignment,
  source_url = excluded.source_url;

commit;
