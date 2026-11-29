import 'package:quiz_app/models/quiz_question.dart';

// The first answer in each list is the correct one; answers are shuffled
// before they are shown.
const questions = [
  QuizQuestion(
    category: 'History',
    text: 'Cleopatra lived closer in time to which of these events?',
    answers: [
      'The first Moon landing',
      'The building of the Great Pyramid of Giza',
      'The founding of ancient Egypt',
      'The end of the last Ice Age',
    ],
    fact:
        'The Great Pyramid was built around 2560 BC, about 2,500 years before '
        'Cleopatra. She died in 30 BC, about 2,000 years before Apollo 11 '
        'landed in 1969.',
  ),
  QuizQuestion(
    category: 'Nature',
    text: 'How many hearts does an octopus have?',
    answers: ['3', '1', '2', '8'],
    fact:
        'Two hearts pump blood through the gills and the third pumps it to '
        'the rest of the body. Their blood is blue too, because it carries '
        'oxygen with copper instead of iron.',
  ),
  QuizQuestion(
    category: 'Science',
    text: 'On Venus, which of these is true?',
    answers: [
      'A day is longer than a year',
      'A year is exactly one day',
      'It never gets dark',
      'The Sun rises twice a day',
    ],
    fact:
        'Venus spins very slowly. One rotation takes about 243 Earth days, '
        'but one trip around the Sun takes only about 225. It also spins '
        'backwards, so the Sun rises in the west.',
  ),
  QuizQuestion(
    category: 'History',
    text: 'Which of these existed first?',
    answers: [
      'The University of Oxford',
      'The Aztec city of Tenochtitlan',
      'Machu Picchu',
      'Gutenberg\'s printing press',
    ],
    fact:
        'Teaching at Oxford was happening by 1096. Tenochtitlan was founded '
        'in 1325, more than 200 years later.',
  ),
  QuizQuestion(
    category: 'Nature',
    text: 'Which of these is botanically a berry?',
    answers: ['Banana', 'Strawberry', 'Raspberry', 'Blackberry'],
    fact:
        'To a botanist, a berry grows from a single flower with one ovary. '
        'Bananas, grapes and even avocados count. Strawberries and '
        'raspberries don\'t.',
  ),
  QuizQuestion(
    category: 'Science',
    text:
        'If you could fold a 0.1 mm sheet of paper in half over and over, '
        'how many folds would it take to reach the Moon?',
    answers: ['About 42', 'About 1,000', 'About 100,000', 'About 1 million'],
    fact:
        'Each fold doubles the thickness. After 42 folds the paper would be '
        'about 440,000 km thick, which is past the Moon\'s distance of '
        'about 384,000 km.',
  ),
  QuizQuestion(
    category: 'Nature',
    text: 'Which appeared on Earth first?',
    answers: ['Sharks', 'Trees', 'Dinosaurs', 'Flowers'],
    fact:
        'Sharks have been around for about 450 million years. The first '
        'trees appeared about 385 million years ago, so sharks are older '
        'than trees.',
  ),
  QuizQuestion(
    category: 'Food',
    text:
        'Archaeologists found which food in ancient Egyptian tombs still '
        'edible after 3,000 years?',
    answers: ['Honey', 'Salted fish', 'Olive oil', 'Dried dates'],
    fact:
        'Honey has very little water and is acidic, so bacteria can\'t grow '
        'in it. Sealed properly, it can basically last forever.',
  ),
  QuizQuestion(
    category: 'Nature',
    text: 'What is unusual about wombat poop?',
    answers: [
      'It is shaped like cubes',
      'It glows in the dark',
      'It is perfectly round',
      'It smells like flowers',
    ],
    fact:
        'The last part of a wombat\'s intestine stretches unevenly, which '
        'shapes its droppings into cubes. Wombats use them to mark their '
        'territory, and cubes don\'t roll away.',
  ),
  QuizQuestion(
    category: 'Math',
    text: 'When you shuffle a deck of 52 cards well, the order you get is most '
        'likely...',
    answers: [
      'One that has never existed before',
      'One that someone gets about once a year',
      'One of only a few million possible orders',
      'The same as a brand-new deck',
    ],
    fact:
        'There are 52! (52 factorial) possible orders, about 8 × 10⁶⁷. '
        'That\'s more than the number of atoms on Earth, so your shuffle '
        'has almost certainly never happened before.',
  ),
  QuizQuestion(
    category: 'Science',
    text: 'Which planet would float if you could drop it in a giant bathtub?',
    answers: ['Saturn', 'Jupiter', 'Mars', 'Neptune'],
    fact:
        'Saturn is mostly hydrogen and helium. Its average density is about '
        '0.69 g/cm³, which is less than water at 1 g/cm³.',
  ),
  QuizQuestion(
    category: 'Business',
    text: 'In what year was Nintendo founded?',
    answers: ['1889', '1975', '1983', '1946'],
    fact:
        'Nintendo started in Kyoto in 1889 making handmade playing cards. '
        'Before video games it also tried a taxi company and instant rice.',
  ),
  QuizQuestion(
    category: 'Nature',
    text: 'Which of these is bigger?',
    answers: [
      'The number of trees on Earth',
      'The number of stars in the Milky Way',
      'They are almost exactly equal',
      'Nobody has any estimate',
    ],
    fact:
        'A 2015 study estimated about 3 trillion trees on Earth. The Milky '
        'Way has an estimated 100 to 400 billion stars.',
  ),
  QuizQuestion(
    category: 'Science',
    text: 'In summer, the Eiffel Tower can get taller by about...',
    answers: ['15 cm', '1 mm', '2 m', 'It never changes'],
    fact:
        'Iron expands when it heats up. On hot days the tower can grow by up '
        'to about 15 cm, and it shrinks again when it cools.',
  ),
  QuizQuestion(
    category: 'Science',
    text: 'About how much would one teaspoon of neutron star weigh on Earth?',
    answers: [
      'About a billion tonnes',
      'About as much as a car',
      'About 1 kilogram',
      'About as much as an elephant',
    ],
    fact:
        'A neutron star packs more mass than the Sun into a ball about 20 km '
        'wide. A teaspoon of it would weigh roughly as much as a mountain.',
  ),
  QuizQuestion(
    category: 'Nature',
    text: 'Which animal has survived being exposed to the vacuum of space?',
    answers: ['The tardigrade', 'The cockroach', 'The jellyfish', 'The ant'],
    fact:
        'In 2007, tardigrades rode outside a satellite and were exposed to '
        'space. Many survived and later had healthy babies.',
  ),
  QuizQuestion(
    category: 'History',
    text: 'For about how long was the Great Pyramid the tallest building on '
        'Earth?',
    answers: [
      'About 3,800 years',
      'About 200 years',
      'About 900 years',
      'About 50 years',
    ],
    fact:
        'The Great Pyramid stood at about 146 m and held the record until '
        'Lincoln Cathedral\'s spire passed it around 1311 AD.',
  ),
  QuizQuestion(
    category: 'Science',
    text: 'How long does sunlight take to reach Earth?',
    answers: [
      'About 8 minutes',
      'It arrives instantly',
      'About 8 seconds',
      'About 8 hours',
    ],
    fact:
        'Light from the Sun takes about 8 minutes and 20 seconds to reach '
        'us. So you always see the Sun as it was a few minutes ago.',
  ),
  QuizQuestion(
    category: 'Science',
    text: 'Averaged over time, which planet is closest to Earth?',
    answers: ['Mercury', 'Venus', 'Mars', 'Jupiter'],
    fact:
        'Venus gets closest, but it spends a lot of time on the far side of '
        'the Sun. Mercury never strays far from the Sun, so over time it is '
        'the closest planet to Earth, and to every other planet too.',
  ),
  QuizQuestion(
    category: 'Nature',
    text: 'Roughly how much of Earth\'s oxygen is made in the ocean?',
    answers: ['About half', 'Almost none', 'About 5%', 'All of it'],
    fact:
        'Tiny ocean plants called phytoplankton make roughly half of the '
        'oxygen produced on Earth. One kind, Prochlorococcus, is so common '
        'it may be the most plentiful living thing that photosynthesizes.',
  ),
];
