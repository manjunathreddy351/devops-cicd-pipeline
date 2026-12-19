
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>BANKAI STREAM | Watch Movies</title>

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
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 5%;
    background: #080808;
    position: sticky;
    top: 0;
    z-index: 10;
}

.logo {
    font-size: 27px;
    font-weight: bold;
    color: #e50914;
}

nav {
    display: flex;
    gap: 25px;
}

nav a {
    color: white;
    text-decoration: none;
    cursor: pointer;
}

nav a:hover {
    color: #e50914;
}

.search input {
    padding: 11px;
    background: #222;
    border: 1px solid #555;
    color: white;
    border-radius: 5px;
}

.hero {
    height: 520px;
    padding: 120px 6%;
    background:
    linear-gradient(90deg, #000 5%, transparent 100%),
    linear-gradient(0deg, #080808, transparent 50%),
    url("https://image.tmdb.org/t/p/original/8b8R8l88Qje9dn9OE8PY05Nxl1X.jpg")
    center/cover;
}

.hero h1 {
    font-size: 55px;
    margin-bottom: 20px;
}

.hero p {
    font-size: 18px;
    margin-bottom: 25px;
}

.btn {
    padding: 13px 28px;
    border: none;
    border-radius: 5px;
    font-weight: bold;
    cursor: pointer;
    margin-right: 10px;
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
    padding: 25px 5%;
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
    transition: .3s;
}

.movie:hover {
    transform: scale(1.06);
}

.movie img {
    width: 100%;
    height: 240px;
    object-fit: cover;
    border-radius: 7px;
}

.movie h3 {
    font-size: 15px;
    margin-top: 9px;
}

.movie p {
    color: #aaa;
    font-size: 12px;
    margin-top: 5px;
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

.modal-box {
    background: #181818;
    padding: 30px;
    width: 350px;
    max-width: 90%;
    text-align: center;
    border-radius: 10px;
}

.modal-box img {
    width: 180px;
    border-radius: 8px;
    margin: 15px;
}

.modal-box h2 {
    margin: 10px;
}

.close {
    float: right;
    background: none;
    border: none;
    color: white;
    font-size: 25px;
    cursor: pointer;
}

footer {
    text-align: center;
    padding: 35px;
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

    .hero {
        height: 400px;
        padding-top: 100px;
    }

    .hero h1 {
        font-size: 35px;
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
    <p>Movies, Series and Anime. All in one place.</p>
    <button class="btn play" onclick="showFeatured()">▶ Play Now</button>
    <button class="btn info" onclick="showFeatured()">More Info</button>
</section>

<section class="section" id="trending">
    <h2>🔥 Trending Now</h2>
    <div class="movies" id="movieList"></div>
</section>

<section class="section" id="movies">
    <h2>🎬 Popular Movies</h2>
    <div class="movies" id="popularList"></div>
</section>

<section class="section" id="series">
    <h2>📺 Popular Series</h2>
    <div class="movies" id="seriesList"></div>
</section>

<div class="modal" id="modal">
    <div class="modal-box">
        <button class="close" onclick="closeModal()">×</button>
        <img id="modalImage" src="" alt="Movie poster">
        <h2 id="modalTitle"></h2>
        <p id="modalCategory"></p>
        <br>
        <button class="btn play" onclick="playMovie()">▶ Play</button>
    </div>
</div>

<footer>
    <h2 class="logo">BANKAI STREAM</h2>
    <p>Enjoy Movies. Enjoy Entertainment.</p>
    <p>© 2026 BANKAI STREAM. All rights reserved.</p>
</footer>

<script>

const movies = [
    {
        title: "Avengers Endgame",
        category: "Action • 2019",
        image: "https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg"
    },
    {
        title: "Interstellar",
        category: "Sci-Fi • 2014",
        image: "https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg"
    },
    {
        title: "Inception",
        category: "Thriller • 2010",
        image: "https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg"
    },
    {
        title: "Joker",
        category: "Drama • 2019",
        image: "https://image.tmdb.org/t/p/w500/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg"
    },
    {
        title: "The Dark Knight",
        category: "Action • 2008",
        image: "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg"
    },
    {
        title: "Avatar",
        category: "Adventure • 2009",
        image: "https://image.tmdb.org/t/p/w500/kyeqWdyUXW608qlYkRqosgbbJyK.jpg"
    }
];

const series = [
    {
        title: "Stranger Things",
        category: "Sci-Fi • Series",
        image: "https://image.tmdb.org/t/p/w500/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg"
    },
    {
        title: "Breaking Bad",
        category: "Crime • Series",
        image: "https://image.tmdb.org/t/p/w500/ggFHVNu6YYI5L9pCfOacjizRGt.jpg"
    },
    {
        title: "Wednesday",
        category: "Mystery • Series",
        image: "https://image.tmdb.org/t/p/w500/9PFonBhy4cQy7Jz20NpMygczOkv.jpg"
    },
    {
        title: "The Witcher",
        category: "Fantasy • Series",
        image: "https://image.tmdb.org/t/p/w500/7vjaCdMw15FEbXyLQTVa04URsPm.jpg"
    }
];

function createMovies(list, container) {
    const element = document.getElementById(container);
    element.innerHTML = "";

    list.forEach(movie => {
        element.innerHTML += `
            <div class="movie" onclick='openMovie(${JSON.stringify(movie).replace(/'/g, "&#39;")})'>
                <img src="${movie.image}" alt="${movie.title}">
                <h3>${movie.title}</h3>
                <p>${movie.category}</p>
            </div>
        `;
    });
}

function openMovie(movie) {
    document.getElementById("modalImage").src = movie.image;
    document.getElementById("modalTitle").innerText = movie.title;
    document.getElementById("modalCategory").innerText = movie.category;
    document.getElementById("modal").style.display = "flex";
}

function closeModal() {
    document.getElementById("modal").style.display = "none";
}

function searchMovies() {
    const value = document.getElementById("search").value.toLowerCase();

    createMovies(
        movies.filter(m => m.title.toLowerCase().includes(value)),
        "movieList"
    );
}

function showFeatured() {
    openMovie(movies[0]);
}

function playMovie() {
    alert("Add a licensed video URL to enable movie playback.");
}

createMovies(movies, "movieList");
createMovies(movies, "popularList");
createMovies(series, "seriesList");

</script>

</body>
</html>
