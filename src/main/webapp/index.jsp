
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>BANKAI STREAM | Movies & Series</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: #080808;
    color: white;
    font-family: Arial, sans-serif;
}

header {
    background: #101010;
    padding: 20px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    position: sticky;
    top: 0;
    z-index: 10;
}

.logo {
    color: #e50914;
    font-size: 27px;
    font-weight: bold;
}

nav {
    display: flex;
    gap: 25px;
}

nav a {
    text-decoration: none;
    color: white;
}

nav a:hover {
    color: #e50914;
}

.search input {
    padding: 12px;
    background: #222;
    color: white;
    border: 1px solid #555;
    border-radius: 5px;
}

.hero {
    height: 500px;
    padding: 130px 6%;
    background:
    linear-gradient(90deg, #000 5%, transparent),
    linear-gradient(0deg, #080808, transparent),
    url("https://image.tmdb.org/t/p/original/8b8R8l88Qje9dn9OE8PY05Nxl1X.jpg")
    center/cover;
}

.hero h1 {
    font-size: 50px;
    margin-bottom: 20px;
}

.hero p {
    font-size: 19px;
    margin-bottom: 25px;
}

button {
    padding: 13px 25px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-weight: bold;
}

.play {
    background: white;
    color: black;
}

.info {
    background: #555;
    color: white;
}

.section {
    padding: 30px 5%;
}

.section h2 {
    margin-bottom: 20px;
}

.movies {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
    gap: 20px;
}

.movie {
    cursor: pointer;
    transition: 0.3s;
}

.movie:hover {
    transform: scale(1.05);
}

.movie img {
    width: 100%;
    height: 240px;
    object-fit: cover;
    border-radius: 7px;
}

.movie h3 {
    margin-top: 10px;
    font-size: 15px;
}

.movie p {
    color: #aaa;
    margin-top: 5px;
    font-size: 12px;
}

.modal {
    display: none;
    position: fixed;
    inset: 0;
    background: #000e;
    z-index: 20;
    justify-content: center;
    align-items: center;
}

.modal-content {
    background: #181818;
    padding: 30px;
    width: 350px;
    max-width: 90%;
    text-align: center;
    border-radius: 10px;
}

.modal-content img {
    width: 180px;
    border-radius: 8px;
    margin: 15px;
}

.close {
    float: right;
    background: transparent;
    color: white;
    font-size: 25px;
}

footer {
    padding: 35px;
    text-align: center;
    color: #888;
    border-top: 1px solid #222;
}

@media(max-width: 650px) {
    header {
        flex-wrap: wrap;
        gap: 15px;
    }

    nav {
        gap: 12px;
    }

    .hero h1 {
        font-size: 32px;
    }
}
</style>
</head>

<body>

<header>

    <div class="logo">BANKAI STREAM</div>

    <nav>
        <a href="#">Home</a>
        <a href="#movies">Movies</a>
        <a href="#series">Series</a>
        <a href="#trending">Trending</a>
    </nav>

    <div class="search">
        <input type="text" id="search"
        placeholder="Search movies..." onkeyup="searchMovies()">
    </div>

</header>

<section class="hero">

    <h1>Unlimited Entertainment.</h1>

    <p>Watch Movies, Web Series and Anime Anytime.</p>

    <button class="play" onclick="showMovie('Interstellar')">
        ▶ Play Now
    </button>

    <button class="info" onclick="showMovie('Interstellar')">
        More Info
    </button>

</section>

<section class="section" id="trending">

    <h2>🔥 Trending Now</h2>

    <div class="movies" id="trendingMovies"></div>

</section>

<section class="section" id="movies">

    <h2>🎬 Popular Movies</h2>

    <div class="movies" id="movieList"></div>

</section>

<section class="section" id="series">

    <h2>📺 Popular Series</h2>

    <div class="movies" id="seriesList"></div>

</section>

<div class="modal" id="movieModal">

    <div class="modal-content">

        <button class="close" onclick="closeModal()">×</button>

        <img id="poster" src="" alt="Movie poster">

        <h2 id="movieTitle"></h2>

        <p id="movieCategory"></p>

        <br>

        <button class="play" onclick="playMovie()">
            ▶ Watch Now
        </button>

    </div>

</div>

<footer>

    <h2 class="logo">BANKAI STREAM</h2>

    <p>Movies | Series | Anime</p>

    <p>© 2026 BANKAI STREAM. All Rights Reserved.</p>

</footer>

<script>

const movies = [
{
title: "Interstellar",
category: "Sci-Fi | 2014",
image: "https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg"
},
{
title: "Avengers Endgame",
category: "Action | 2019",
image: "https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg"
},
{
title: "Inception",
category: "Thriller | 2010",
image: "https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg"
},
{
title: "Joker",
category: "Drama | 2019",
image: "https://image.tmdb.org/t/p/w500/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg"
},
{
title: "The Dark Knight",
category: "Action | 2008",
image: "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg"
},
{
title: "Avatar",
category: "Adventure | 2009",
image: "https://image.tmdb.org/t/p/w500/kyeqWdyUXW608qlYkRqosgbbJyK.jpg"
}
];

const series = [
{
title: "Stranger Things",
category: "Sci-Fi | Series",
image: "https://image.tmdb.org/t/p/w500/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg"
},
{
title: "Breaking Bad",
category: "Crime | Series",
image: "https://image.tmdb.org/t/p/w500/ggFHVNu6YYI5L9pCfOacjizRGt.jpg"
},
{
title: "Wednesday",
category: "Mystery | Series",
image: "https://image.tmdb.org/t/p/w500/9PFonBhy4cQy7Jz20NpMygczOkv.jpg"
},
{
title: "The Witcher",
category: "Fantasy | Series",
image: "https://image.tmdb.org/t/p/w500/7vjaCdMw15FEbXyLQTVa04URsPm.jpg"
}
];

let selectedMovie = null;

function displayMovies(list, elementId) {

    const container = document.getElementById(elementId);

    container.innerHTML = "";

    list.forEach(movie => {

        const card = document.createElement("div");
        card.className = "movie";

        card.innerHTML = `
            <img src="${movie.image}" alt="${movie.title}">
            <h3>${movie.title}</h3>
            <p>${movie.category}</p>
        `;

        card.onclick = () => openModal(movie);

        container.appendChild(card);

    });
}

function openModal(movie) {

    selectedMovie = movie;

    document.getElementById("poster").src = movie.image;
    document.getElementById("movieTitle").innerText = movie.title;
    document.getElementById("movieCategory").innerText = movie.category;

    document.getElementById("movieModal").style.display = "flex";

}

function showMovie(title) {

    const movie = movies.find(m => m.title === title);

    if (movie) openModal(movie);

}

function closeModal() {

    document.getElementById("movieModal").style.display = "none";

}

function searchMovies() {

    const value = document.getElementById("search").value.toLowerCase();

    const filtered = movies.filter(movie =>
        movie.title.toLowerCase().includes(value)
    );

    displayMovies(filtered, "movieList");

}

function playMovie() {

    alert("Add a licensed video URL to enable movie playback.");

}

displayMovies(movies, "trendingMovies");
displayMovies(movies, "movieList");
displayMovies(series, "seriesList");

</script>

</body>
</html>
