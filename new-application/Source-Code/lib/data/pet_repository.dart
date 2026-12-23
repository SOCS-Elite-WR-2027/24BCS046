import '../models/pet.dart';

/// Seeded local catalog of rescued pets.
const List<Pet> seededPets = <Pet>[
  Pet(
    id: 'p1', name: 'Buddy', species: PetSpecies.dog, breed: 'Golden Retriever',
    ageMonths: 24, gender: 'Male', size: PetSize.large, shelterName: 'Happy Paws Shelter',
    location: 'Coimbatore', description: 'A friendly, loyal companion who loves fetch and long walks. Great with families and kids.',
    healthNotes: 'Vaccinated, neutered, healthy.', imageSeed: 10, status: PetStatus.available, isFeatured: true,
  ),
  Pet(
    id: 'p2', name: 'Luna', species: PetSpecies.cat, breed: 'Siamese',
    ageMonths: 14, gender: 'Female', size: PetSize.small, shelterName: 'Whisker Haven',
    location: 'Chennai', description: 'A calm, affectionate cat who enjoys sunny windowsills and gentle cuddles.',
    healthNotes: 'Vaccinated, spayed, healthy.', imageSeed: 21, status: PetStatus.available, isFeatured: true,
  ),
  Pet(
    id: 'p3', name: 'Max', species: PetSpecies.dog, breed: 'Labrador',
    ageMonths: 36, gender: 'Male', size: PetSize.large, shelterName: 'Happy Paws Shelter',
    location: 'Coimbatore', description: 'Playful and energetic, Max loves water and is already basic-trained.',
    healthNotes: 'Vaccinated, neutered.', imageSeed: 12, status: PetStatus.available, isFeatured: true,
  ),
  Pet(
    id: 'p4', name: 'Milo', species: PetSpecies.cat, breed: 'Persian',
    ageMonths: 30, gender: 'Male', size: PetSize.medium, shelterName: 'Purrfect Home',
    location: 'Bengaluru', description: 'A fluffy sweetheart who prefers a quiet home and loves being brushed.',
    healthNotes: 'Vaccinated, neutered, needs regular grooming.', imageSeed: 22, status: PetStatus.available, isFeatured: false,
  ),
  Pet(
    id: 'p5', name: 'Bella', species: PetSpecies.dog, breed: 'Beagle',
    ageMonths: 10, gender: 'Female', size: PetSize.medium, shelterName: 'Second Chance Rescue',
    location: 'Madurai', description: 'Curious and cheerful, Bella is great at sniffing out fun and loves company.',
    healthNotes: 'Vaccinated, dewormed.', imageSeed: 14, status: PetStatus.available, isFeatured: true,
  ),
  Pet(
    id: 'p6', name: 'Coco', species: PetSpecies.cat, breed: 'Maine Coon',
    ageMonths: 8, gender: 'Female', size: PetSize.large, shelterName: 'Whisker Haven',
    location: 'Chennai', description: 'A gentle giant kitten with a playful personality and a big purr.',
    healthNotes: 'Vaccinated, healthy.', imageSeed: 23, status: PetStatus.available, isFeatured: false,
  ),
  Pet(
    id: 'p7', name: 'Rocky', species: PetSpecies.dog, breed: 'Indie',
    ageMonths: 18, gender: 'Male', size: PetSize.medium, shelterName: 'Street Tails Rescue',
    location: 'Salem', description: 'A brave rescued indie who is loyal, smart, and ready for a loving home.',
    healthNotes: 'Vaccinated, neutered, recovering well.', imageSeed: 15, status: PetStatus.pending, isFeatured: false,
  ),
  Pet(
    id: 'p8', name: 'Daisy', species: PetSpecies.dog, breed: 'Pomeranian',
    ageMonths: 20, gender: 'Female', size: PetSize.small, shelterName: 'Happy Paws Shelter',
    location: 'Coimbatore', description: 'Tiny, bubbly, and full of charm. Daisy loves laps and short walks.',
    healthNotes: 'Vaccinated, spayed.', imageSeed: 16, status: PetStatus.available, isFeatured: false,
  ),
  Pet(
    id: 'p9', name: 'Leo', species: PetSpecies.cat, breed: 'Tabby',
    ageMonths: 5, gender: 'Male', size: PetSize.small, shelterName: 'Purrfect Home',
    location: 'Bengaluru', description: 'An adventurous kitten who loves toys and making new friends.',
    healthNotes: 'Vaccinated, dewormed.', imageSeed: 24, status: PetStatus.available, isFeatured: true,
  ),
  Pet(
    id: 'p10', name: 'Bruno', species: PetSpecies.dog, breed: 'German Shepherd',
    ageMonths: 48, gender: 'Male', size: PetSize.large, shelterName: 'Guardian Paws',
    location: 'Trichy', description: 'Confident and protective, Bruno bonds deeply and loves structured play.',
    healthNotes: 'Vaccinated, neutered, fit.', imageSeed: 18, status: PetStatus.available, isFeatured: false,
  ),
  Pet(
    id: 'p11', name: 'Nala', species: PetSpecies.cat, breed: 'Indie Cat',
    ageMonths: 16, gender: 'Female', size: PetSize.small, shelterName: 'Street Tails Rescue',
    location: 'Salem', description: 'A sweet rescued cat who warms up quickly and loves chin scratches.',
    healthNotes: 'Vaccinated, spayed.', imageSeed: 25, status: PetStatus.available, isFeatured: false,
  ),
  Pet(
    id: 'p12', name: 'Charlie', species: PetSpecies.dog, breed: 'Cocker Spaniel',
    ageMonths: 28, gender: 'Male', size: PetSize.medium, shelterName: 'Second Chance Rescue',
    location: 'Madurai', description: 'Gentle and affectionate, Charlie is happiest when he is near people.',
    healthNotes: 'Vaccinated, neutered, healthy.', imageSeed: 19, status: PetStatus.adopted, isFeatured: false,
  ),
];
