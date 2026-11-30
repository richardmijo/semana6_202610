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
    required this.directorHandle,
    required this.duration,
    required this.clipTitle,
    required this.soundtrack,
    required this.synopsis,
    required this.quote,
    required this.likesCount,
    required this.commentsCount,
    required this.rating,
    required this.posterAsset,
    required this.accentColors,
    required this.tags,
    required this.comments,
  });

  final String id;
  final String title;
  final int year;
  final String genre;
  final String director;
  final String directorHandle;
  final String duration;
  final String clipTitle;
  final String soundtrack;
  final String synopsis;
  final String quote;
  final int likesCount;
  final int commentsCount;
  final double rating;
  final String posterAsset;
  final List<Color> accentColors;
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
    directorHandle: '@nolan.archives',
    duration: '2h 49m',
    clipTitle: 'Escena del acoplamiento • 0:58',
    soundtrack: 'Hans Zimmer — No Time for Caution',
    synopsis:
        'Un grupo de exploradores cruza un agujero de gusano en busca de un nuevo hogar para la humanidad mientras el tiempo corre distinto en cada planeta.',
    quote: '“No es posible.” — “No. Es necesario.”',
    likesCount: 48200,
    commentsCount: 1420,
    rating: 4.9,
    posterAsset: 'assets/posters/interstellar.jpg',
    accentColors: [Color(0xFF0B1320), Color(0xFF1C2D42)],
    tags: ['#SciFi', '#IMAX', '#HansZimmer'],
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
    directorHandle: '@arrakis.reels',
    duration: '2h 46m',
    clipTitle: 'Cabalgando el gusano de arena • 1:12',
    soundtrack: 'Hans Zimmer — Worm Ride',
    synopsis:
        'Paul Atreides se une a Chani y a los Fremen en el desierto de Arrakis mientras enfrenta el destino que podría cambiar el universo.',
    quote: '“El que puede destruir algo tiene el control absoluto sobre ello.”',
    likesCount: 62500,
    commentsCount: 2310,
    rating: 4.8,
    posterAsset: 'assets/posters/dune_2.jpg',
    accentColors: [Color(0xFF2B1608), Color(0xFF7D4215)],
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
        text: 'El sonido en la sala literalmente hacía vibrar las butacas.',
        likes: 204,
      ),
    ],
  ),
  Movie(
    id: 'spider-verse',
    title: 'Across the Spider-Verse',
    year: 2023,
    genre: 'Animación',
    director: 'Joaquim Dos Santos',
    directorHandle: '@spiderverse.club',
    duration: '2h 20m',
    clipTitle: 'Persecución en Nueva York-928 • 1:05',
    soundtrack: 'Daniel Pemberton — Across the Titles',
    synopsis:
        'Miles Morales cruza el Multiverso y se encuentra con un equipo encargado de proteger la existencia misma de cada dimensión.',
    quote: '“Todos me dicen cómo debe ir mi historia. Nah, yo haré la mía.”',
    likesCount: 91300,
    commentsCount: 3890,
    rating: 4.9,
    posterAsset: 'assets/posters/spider_verse.jpg',
    accentColors: [Color(0xFF1F0A2E), Color(0xFF8E1B56)],
    tags: ['#Animación', '#Multiverso', '#ArteVisual'],
    comments: [
      MovieComment(
        author: 'Diego T.',
        handle: '@diegomotion',
        text: 'Cambian el estilo de animación según la emoción del personaje, brutal.',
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
    directorHandle: '@seoul.cinema',
    duration: '2h 12m',
    clipTitle: 'La noche de lluvia en la mansión • 0:54',
    soundtrack: 'Jung Jae-il — The Belt of Faith',
    synopsis:
        'La familia Kim se infiltra poco a poco en la lujosa residencia de los adinerados Park hasta que un secreto bajo la casa lo cambia todo.',
    quote: '“El mejor plan es no tener ningún plan.”',
    likesCount: 54100,
    commentsCount: 1980,
    rating: 4.8,
    posterAsset: 'assets/posters/parasite.jpg',
    accentColors: [Color(0xFF0E1D16), Color(0xFF2B4635)],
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
        text: 'El simbolismo de las escaleras y la lluvia es cine puro.',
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
    directorHandle: '@jazz.frames',
    duration: '1h 46m',
    clipTitle: 'Solo final de Caravan • 1:18',
    soundtrack: 'John Wasson — Caravan',
    synopsis:
        'Un joven baterista de jazz ingresa al conservatorio más exigente del país, donde un temible director lo lleva al límite físico y mental.',
    quote: '“No hay dos palabras más dañinas que: buen trabajo.”',
    likesCount: 43700,
    commentsCount: 1650,
    rating: 4.9,
    posterAsset: 'assets/posters/whiplash.jpg',
    accentColors: [Color(0xFF1A1205), Color(0xFF6B4B16)],
    tags: ['#Jazz', '#Tensión', '#Montaje'],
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
    directorHandle: '@ghibli.moments',
    duration: '2h 05m',
    clipTitle: 'El tren sobre el océano • 0:49',
    soundtrack: 'Joe Hisaishi — The Sixth Station',
    synopsis:
        'Durante una mudanza, Chihiro entra en un mundo gobernado por espíritus y debe encontrar el valor para rescatar a sus padres.',
    quote: '“Nada de lo que sucede se olvida jamás, aunque no puedas recordarlo.”',
    likesCount: 73400,
    commentsCount: 2840,
    rating: 5.0,
    posterAsset: 'assets/posters/spirited_away.jpg',
    accentColors: [Color(0xFF0A1D38), Color(0xFF286090)],
    tags: ['#StudioGhibli', '#Anime', '#Nostalgia'],
    comments: [
      MovieComment(
        author: 'Paula N.',
        handle: '@pau_ghibli',
        text: 'La escena del tren en silencio con Joe Hisaishi es paz absoluta.',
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
