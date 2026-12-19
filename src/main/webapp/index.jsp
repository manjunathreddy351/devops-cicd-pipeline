
import React, { useEffect, useState } from "react";
import "./App.css";

const movies = [
  {
    id: 1,
    title: "The Dark Knight",
    category: "Action",
    year: 2008,
    image: "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg"
  },
  {
    id: 2,
    title: "Interstellar",
    category: "Sci-Fi",
    year: 2014,
    image: "https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg"
  },
  {
    id: 3,
    title: "Inception",
    category: "Thriller",
    year: 2010,
    image: "https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg"
  },
  {
    id: 4,
    title: "Avengers Endgame",
    category: "Action",
    year: 2019,
    image: "https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg"
  },
  {
    id: 5,
    title: "Joker",
    category: "Drama",
    year: 2019,
    image: "https://image.tmdb.org/t/p/w500/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg"
  },
  {
    id: 6,
    title: "Avatar",
    category: "Adventure",
    year: 2009,
    image: "https://image.tmdb.org/t/p/w500/kyeqWdyUXW608qlYkRqosgbbJyK.jpg"
  }
];

function App() {
  const [search, setSearch] = useState("");
  const [selected, setSelected] = useState(null);
  const [movieList, setMovieList] = useState(movies);

  useEffect(() => {
    fetch("http://localhost:8081/api/movies")
      .then(res => {
        if (!res.ok) throw new Error("API unavailable");
        return res.json();
      })
      .then(data => setMovieList(data))
      .catch(() => setMovieList(movies));
  }, []);

  const filtered = movieList.filter(movie =>
    movie.title.toLowerCase().includes(search.toLowerCase())
  );

  return (
    <div className="app">
      <nav className="navbar">
        <h1>BANKAI STREAM</h1>
        <div className="navlinks">
          <span>Home</span>
          <span>Movies</span>
          <span>Series</span>
        </div>
        <input
          placeholder="Search movies..."
          value={search}
          onChange={e => setSearch(e.target.value)}
        />
      </nav>

      <section className="hero">
        <div>
          <h2>Unlimited Entertainment.</h2>
          <p>Watch movies, series and your favourite stories.</p>
          <button onClick={() => setSelected(movieList[0])}>
            Explore Movies
          </button>
        </div>
      </section>

      <section className="content">
        <h2>Trending Now</h2>
        <div className="movie-grid">
          {filtered.map(movie => (
            <div className="movie-card" key={movie.id}
              onClick={() => setSelected(movie)}>
              <img src={movie.image} alt={movie.title} />
              <h3>{movie.title}</h3>
              <p>{movie.category} • {movie.year}</p>
            </div>
          ))}
        </div>
      </section>

      {selected && (
        <div className="modal" onClick={() => setSelected(null)}>
          <div className="modal-content" onClick={e => e.stopPropagation()}>
            <button className="close" onClick={() => setSelected(null)}>
              ✕
            </button>
            <img src={selected.image} alt={selected.title} />
            <h2>{selected.title}</h2>
            <p>{selected.category} • {selected.year}</p>
            <p>Welcome to BANKAI STREAM.</p>
          </div>
        </div>
      )}
    </div>
  );
}

export default App;
