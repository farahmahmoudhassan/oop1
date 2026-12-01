/*3 Implement the class Movie as code below. An object of a class Movie
represents a film.
 */
class Movie {
  String title;
  String studio;
  String rating;

  // First constructor
  Movie(this.title, this.studio, this.rating);

  // Second constructor
  Movie.defaultRating(this.title, this.studio) : rating = "PG";

  // Return movies that contain "PG" in rating
  List<Movie> getPG(List<Movie> movies) {
    List<Movie> pgMovies = [];

    for (int i = 0; i < movies.length; i++) {
      if (movies[i].rating.contains("PG")) {
        pgMovies.add(movies[i]);
      }
    }

    return pgMovies;
  }
}

void main() {
  // Movie with all data
  Movie movie1 = Movie(
    "Casino Royale",
    "Eon Productions",
    "PG13",
  );

  // Movie using second constructor
  Movie movie2 = Movie.defaultRating(
    "The Lion King",
    "Disney",
  );

  Movie movie3 = Movie(
    "Toy Story",
    "Pixar",
    "G",
  );

  List<Movie> movies = [
    movie1,
    movie2,
    movie3,
  ];

  // Test getPG
  List<Movie> pgMovies = movie1.getPG(movies);

  for (int i = 0; i < pgMovies.length; i++) {
    print(pgMovies[i].title);
    print(pgMovies[i].rating);
  }
}
