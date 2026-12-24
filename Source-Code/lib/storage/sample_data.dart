import '../models/pet_model.dart';
import '../models/shelter_model.dart';

/// Local sample dataset used in the initial offline-first stage.
abstract final class SampleData {
  static const List<ShelterModel> shelters = [
    ShelterModel(
      id: 'shelter_1',
      name: 'Paws & Haven Rescue',
      city: 'Bengaluru',
      address: '42 Indiranagar 100ft Rd',
      phone: '+91 80 4123 5566',
      email: 'care@pawsandhaven.org',
      description: 'Community-driven rescue focused on dogs and cats.',
      isVerified: true,
    ),
    ShelterModel(
      id: 'shelter_2',
      name: 'Happy Tails Sanctuary',
      city: 'Pune',
      address: '18 Koregaon Park Lane 5',
      phone: '+91 20 2612 8899',
      email: 'hello@happytails.org',
      description: 'No-kill sanctuary providing medical care and foster homes.',
      isVerified: true,
    ),
  ];

  static const List<PetModel> pets = [
    PetModel(
      id: 'pet_1',
      name: 'Milo',
      species: PetSpecies.dog,
      breed: 'Golden Retriever Mix',
      ageLabel: '2 yrs',
      gender: 'Male',
      size: 'Medium',
      shelterId: 'shelter_1',
      shelterName: 'Paws & Haven Rescue',
      location: 'Bengaluru',
      description:
          'Gentle, playful, and great with families and other pets. Loves morning walks.',
      isVaccinated: true,
      isNeutered: true,
      status: AdoptionStatus.available,
      tags: ['Friendly', 'House-trained', 'Vaccinated'],
    ),
    PetModel(
      id: 'pet_2',
      name: 'Luna',
      species: PetSpecies.cat,
      breed: 'Domestic Shorthair',
      ageLabel: '1 yr',
      gender: 'Female',
      size: 'Small',
      shelterId: 'shelter_1',
      shelterName: 'Paws & Haven Rescue',
      location: 'Bengaluru',
      description:
          'Calm indoor cat who enjoys sunny windowsills and quiet evenings.',
      isVaccinated: true,
      isNeutered: true,
      status: AdoptionStatus.available,
      tags: ['Calm', 'Indoor', 'Vaccinated'],
    ),
    PetModel(
      id: 'pet_3',
      name: 'Rocky',
      species: PetSpecies.dog,
      breed: 'Indian Pariah',
      ageLabel: '8 mos',
      gender: 'Male',
      size: 'Medium',
      shelterId: 'shelter_2',
      shelterName: 'Happy Tails Sanctuary',
      location: 'Pune',
      description:
          'Energetic and smart puppy eager to learn commands and go on adventures.',
      isVaccinated: true,
      isNeutered: false,
      status: AdoptionStatus.available,
      tags: ['Playful', 'Active', 'Vaccinated'],
    ),
    PetModel(
      id: 'pet_4',
      name: 'Coco',
      species: PetSpecies.rabbit,
      breed: 'Holland Lop',
      ageLabel: '10 mos',
      gender: 'Female',
      size: 'Small',
      shelterId: 'shelter_2',
      shelterName: 'Happy Tails Sanctuary',
      location: 'Pune',
      description:
          'Sweet-natured rabbit used to gentle handling and fresh greens.',
      isVaccinated: false,
      isNeutered: true,
      status: AdoptionStatus.available,
      tags: ['Gentle', 'Quiet'],
    ),
  ];
}
