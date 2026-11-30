import 'package:flutter/material.dart';

class MovieComment {
  const MovieComment({
    required this.author,
    required this.handle,
    required this.text,
    required this.likes,
  });

  final String author;
  final String handle;
  final String text;
  final int likes;
}

class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.genre,
    required this.director,
    required this.duration,
    required this.clipTitle,
    required this.synopsis,
    required this.quote,
    required this.likesCount,
    required this.commentsCount,
    required this.rating,
    required this.accentColors,
    required this.icon,
    required this.tags,
    required this.comments,
  });

  final String id;
  final String title;
  final int year;
  final String genre;
  final String director;
  final String duration;
  final String clipTitle;
  final String synopsis;
  final String quote;
  final int likesCount;
  final int commentsCount;
  final double rating;
  final List<Color> accentColors;
  final IconData icon;
  final List<String> tags;
  final List<MovieComment> comments;
}

const List<Movie> mockMovies = [
  Movie(
    id: 'interstellar',
    title: 'Interstellar',
    year: 2014,
    genre: 'Sci-Fi',
    director: 'Christopher Nolan',
    duration: '2h 49m',
    clipTitle: 'Escena del acoplamiento • 0:58',
    synopsis:
        'Un grupo de exploradores viaja a través de un agujero de gusano en busca de un nuevo hogar para la humanidad mientras el tiempo corre distinto en cada planeta.',
    quote: '“No es posible.” — “No. Es necesario.”',
    likesCount: 48200,
    commentsCount: 1420,
    rating: 4.9,
    accentColors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
    icon: Icons.rocket_launch_rounded,
    tags: ['#SciFi', '#HansZimmer', '#ClásicoModerno'],
    comments: [
      MovieComment(
        author: 'Camila R.',
        handle: '@camicine',
        text: 'El órgano de Hans Zimmer en esta escena sigue poniendo la piel de gallina.',
        likes: 342,
      ),
      MovieComment(
        author: 'Mateo V.',
        handle: '@mateo_dev',
        text: 'La vi 4 veces y recién entendí la paradoja del tiempo.',
        likes: 129,
      ),
    ],
  ),
  Movie(
    id: 'dune-2',
    title: 'Dune: Parte Dos',
    year: 2024,
    genre: 'Sci-Fi',
    director: 'Denis Villeneuve',
    duration: '2h 46m',
    clipTitle: 'Cabalgando el gusano de arena • 1:12',
    synopsis:
        'Paul Atreides se une a Chani y a los Fremen mientras busca venganza contra los conspiradores que destruyeron a su familia en el desierto de Arrakis.',
    quote: '“El que puede destruir algo tiene el control absoluto sobre ello.”',
    likesCount: 62500,
    commentsCount: 2310,
    rating: 4.8,
    accentColors: [Color(0xFF3E1F0D), Color(0xFF8E4A16), Color(0xFFD9822B)],
    icon: Icons.wb_sunny_rounded,
    tags: ['#Arrakis', '#IMAX', '#Fotografía'],
    comments: [
      MovieComment(
        author: 'Sofía M.',
        handle: '@sofi_frames',
        text: 'Cada plano de esta película parece un cuadro pintado.',
        likes: 518,
      ),
      MovieComment(
        author: 'Andrés L.',
        handle: '@andres_cine',
        text: 'El sonido en el cine literalmente hacía vibrar las butacas.',
        likes: 204,
      ),
    ],
  ),
  Movie(
    id: 'spider-verse',
    title: 'Spider-Man: Across the Spider-Verse',
    year: 2023,
    genre: 'Animación',
    director: 'Joaquim Dos Santos',
    duration: '2h 20m',
    clipTitle: 'Persecución en Nueva York-928 • 1:05',
    synopsis:
        'Miles Morales cruza el Multiverso y se encuentra con un equipo de Spider-Personas encargadas de proteger la existencia misma de los universos.',
    quote: '“Todos siguen diciéndome cómo debe ir mi historia. Nah, yo haré la mía.”',
    likesCount: 91300,
    commentsCount: 3890,
    rating: 4.9,
    accentColors: [Color(0xFF2B0A3D), Color(0xFF8E1B56), Color(0xFFE53935)],
    icon: Icons.auto_awesome_rounded,
    tags: ['#Animación', '#Multiverso', '#ArteVisual'],
    comments: [
      MovieComment(
        author: 'Diego T.',
        handle: '@diegomotion',
        text: 'Cambian el estilo de animación según la emoción del personaje, una locura.',
        likes: 870,
      ),
      MovieComment(
        author: 'Valeria P.',
        handle: '@valepop',
        text: 'Ese final me dejó esperando la tercera parte desde el día uno.',
        likes: 412,
      ),
    ],
  ),
  Movie(
    id: 'parasite',
    title: 'Parásitos',
    year: 2019,
    genre: 'Thriller',
    director: 'Bong Joon-ho',
    duration: '2h 12m',
    clipTitle: 'El plan maestro del durazno • 0:54',
    synopsis:
        'La familia Kim, sin empleo pero con gran ingenio, logra infiltrarse poco a poco en la lujosa casa de los adinerados Park hasta que un secreto inesperado lo cambia todo.',
    quote: '“El mejor plan es no tener ningún plan.”',
    likesCount: 54100,
    commentsCount: 1980,
    rating: 4.8,
    accentColors: [Color(0xFF14281D), Color(0xFF2E5339), Color(0xFF4F772D)],
    icon: Icons.stairs_rounded,
    tags: ['#Thriller', '#Oscar', '#GuionMaestro'],
    comments: [
      MovieComment(
        author: 'Lucía G.',
        handle: '@luciareels',
        text: 'El giro a mitad de película te cambia el género completo sin avisar.',
        likes: 615,
      ),
      MovieComment(
        author: 'Carlos H.',
        handle: '@charliefilm',
        text: 'El simbolismo de las escaleras y la altura es cine puro.',
        likes: 289,
      ),
    ],
  ),
  Movie(
    id: 'whiplash',
    title: 'Whiplash',
    year: 2014,
    genre: 'Drama',
    director: 'Damien Chazelle',
    duration: '1h 46m',
    clipTitle: 'Solo final de Caravan • 1:18',
    synopsis:
        'Un joven y ambicioso baterista de jazz ingresa al conservatorio más exigente del país, donde un temible director lo lleva al límite físico y mental.',
    quote: '“No hay dos palabras más dañinas en el idioma que: buen trabajo.”',
    likesCount: 43700,
    commentsCount: 1650,
    rating: 4.9,
    accentColors: [Color(0xFF1F1607), Color(0xFF6B4F1D), Color(0xFFB5892E)],
    icon: Icons.music_note_rounded,
    tags: ['#Jazz', '#Tensión', '#Edición'],
    comments: [
      MovieComment(
        author: 'Esteban Q.',
        handle: '@estebandrums',
        text: 'Los últimos 10 minutos tienen más tensión que cualquier película de acción.',
        likes: 492,
      ),
    ],
  ),
  Movie(
    id: 'spirited-away',
    title: 'El Viaje de Chihiro',
    year: 2001,
    genre: 'Animación',
    director: 'Hayao Miyazaki',
    duration: '2h 05m',
    clipTitle: 'El tren sobre el océano • 0:49',
    synopsis:
        'Durante una mudanza, Chihiro entra por accidente en un mundo mágico gobernado por espíritus y debe encontrar el valor para rescatar a sus padres.',
    quote: '“Nada de lo que sucede se olvida jamás, aunque no puedas recordarlo.”',
    likesCount: 73400,
    commentsCount: 2840,
    rating: 5.0,
    accentColors: [Color(0xFF0B2545), Color(0xFF134074), Color(0xFF3E92CC)],
    icon: Icons.train_rounded,
    tags: ['#StudioGhibli', '#Anime', '#Nostalgia'],
    comments: [
      MovieComment(
        author: 'Paula N.',
        handle: '@pau_ghibli',
        text: 'La escena del tren en silencio con la música de Joe Hisaishi es paz pura.',
        likes: 930,
      ),
    ],
  ),
];

Movie? findMovieById(String? id) {
  if (id == null) return null;
  for (final movie in mockMovies) {
    if (movie.id == id) return movie;
  }
  return null;
}

List<String> get movieGenres {
  final genres = <String>{'Todos'};
  for (final movie in mockMovies) {
    genres.add(movie.genre);
  }
  return genres.toList();
}
