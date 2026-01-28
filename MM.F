<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MUCHO MANGO | Vertical Cinema</title>
    <style>
        /* --- CSS VARIABLES (BRAND COLORS) --- */
        :root {
            --bg-color: #0F2A2A;      /* Deep Jungle Green */
            --card-bg: #1A3838;       /* Lighter Teal */
            --primary: #FF7F11;       /* Mango Orange */
            --text-main: #F3EAC2;     /* Sunset Cream */
            --text-muted: #a8a29e;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
        }

        body {
            background-color: var(--bg-color);
            color: var(--text-main);
            overflow-x: hidden;
        }

        /* --- HEADER --- */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 40px;
            background: linear-gradient(to bottom, rgba(15,42,42,1), rgba(15,42,42,0));
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 100;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--primary);
            letter-spacing: 1px;
            text-shadow: 2px 2px 0px #000;
            cursor: pointer;
        }

        .nav-btn {
            background-color: transparent;
            border: 1px solid var(--primary);
            color: var(--primary);
            padding: 8px 20px;
            border-radius: 20px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s;
        }

        .nav-btn:hover {
            background-color: var(--primary);
            color: var(--bg-color);
        }

        /* --- HERO SECTION --- */
        .hero {
            height: 85vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            /* Placeholder for your uploaded poster image */
            background-image: url('assets/Title.MM.KL.jpg'); 
            background-size: cover;
            background-position: center top;
        }

        /* Fallback gradient if image isn't loaded yet */
        .hero::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: linear-gradient(0deg, var(--bg-color) 10%, rgba(15,42,42,0.6) 50%, rgba(15,42,42,0.3) 100%);
        }

        .hero-content {
            position: relative;
            z-index: 10;
            text-align: center;
            max-width: 600px;
            padding: 20px;
            margin-top: 200px;
        }

        .hero-title {
            font-size: 4rem;
            line-height: 1;
            font-weight: 900;
            color: var(--primary);
            text-transform: uppercase;
            text-shadow: 4px 4px 10px rgba(0,0,0,0.8);
            margin-bottom: 10px;
        }

        .hero-subtitle {
            font-size: 1.5rem;
            margin-bottom: 30px;
            text-shadow: 2px 2px 5px rgba(0,0,0,0.9);
        }

        .btn-play {
            background-color: var(--primary);
            color: #fff;
            padding: 15px 40px;
            font-size: 1.2rem;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            font-weight: bold;
            box-shadow: 0 10px 20px rgba(0,0,0,0.5);
            transition: transform 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .btn-play:hover {
            transform: scale(1.05);
        }

        /* --- CAROUSEL SECTION --- */
        .section-title {
            padding: 0 40px;
            margin-top: -50px; /* Pull up into the fade */
            position: relative;
            z-index: 20;
            font-size: 1.2rem;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: var(--text-muted);
        }

        .carousel {
            display: flex;
            overflow-x: auto;
            padding: 20px 40px 60px 40px;
            gap: 20px;
            position: relative;
            z-index: 20;
            scrollbar-width: none; /* Firefox */
        }
        
        .carousel::-webkit-scrollbar {
            display: none; /* Chrome/Safari */
        }

        .card {
            min-width: 200px;
            height: 350px;
            background-color: var(--card-bg);
            border-radius: 12px;
            overflow: hidden;
            position: relative;
            transition: transform 0.3s;
            cursor: pointer;
            border: 1px solid #333;
        }

        .card:hover {
            transform: scale(1.05);
            border-color: var(--primary);
        }

        .card img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            opacity: 0.8;
            transition: opacity 0.3s;
        }

        .card:hover img {
            opacity: 1;
        }

        .card-title {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            padding: 15px;
            background: linear-gradient(to top, black, transparent);
            font-weight: bold;
        }

        /* --- VIDEO MODAL (The Vertical Player) --- */
        .modal {
            display: none; /* Hidden by default */
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.95);
            backdrop-filter: blur(10px);
            justify-content: center;
            align-items: center;
        }

        /* Mobile Container for Video */
        .phone-frame {
            width: 100%;
            max-width: 450px; /* Max width of a large phone */
            height: 100%;
            max-height: 90vh;
            position: relative;
            background: #000;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 0 30px rgba(255, 127, 17, 0.2);
        }

        video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .close-btn {
            position: absolute;
            top: 20px;
            right: 20px;
            color: #fff;
            font-size: 30px;
            cursor: pointer;
            z-index: 1002;
            background: rgba(0,0,0,0.5);
            width: 40px;
            height: 40px;
            border-radius: 50%;
            text-align: center;
            line-height: 40px;
        }

        /* Overlay text on video */
        .video-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            padding: 30px;
            background: linear-gradient(to top, rgba(0,0,0,0.9), transparent);
            pointer-events: none;
        }

        /* --- RESPONSIVE --- */
        @media (max-width: 768px) {
            .hero-title { font-size: 2.5rem; }
            .card { min-width: 140px; height: 250px; }
            .carousel { padding: 20px; }
            .phone-frame { max-height: 100vh; border-radius: 0; }
        }
    </style>
</head>
<body>

    <header>
        <div class="logo">MUCHO MANGO</div>
        <button class="nav-btn">Sign In</button>
    </header>

    <div class="hero">
        <div class="hero-content">
            <h1 class="hero-title">MUCHO MANGO</h1>
            <p class="hero-subtitle">Mayor "Big Al" Pompano</p>
            <button class="btn-play" onclick="openVideo('assets/mucho_mango_trailer.mp4', 'MUCHO MANGO')">
                ▶ WATCH NOW
            </button>
        </div>
    </div>

    <h2 class="section-title">Vertical Series</h2>
    <div class="carousel">
        <div class="card" onclick="openVideo('assets/trailer1.mp4', 'Sunset Hustle')">
            <img src="https://picsum.photos/300/500?random=1" alt="Poster">
            <div class="card-title">Sunset Hustle</div>
        </div>
        <div class="card" onclick="openVideo('assets/trailer2.mp4', 'Palm Beach')">
            <img src="https://picsum.photos/300/500?random=2" alt="Poster">
            <div class="card-title">Palm Beach Confidential</div>
        </div>
        <div class="card" onclick="openVideo('assets/trailer3.mp4', 'Neon Nights')">
            <img src="https://picsum.photos/300/500?random=3" alt="Poster">
            <div class="card-title">Neon Nights</div>
        </div>
        <div class="card" onclick="openVideo('assets/trailer4.mp4', 'Glades')">
            <img src="https://picsum.photos/300/500?random=4" alt="Poster">
            <div class="card-title">Glades & Gators</div>
        </div>
    </div>

    <div id="videoModal" class="modal">
        <div class="phone-frame">
            <div class="close-btn" onclick="closeVideo()">&times;</div>
            <video id="mainPlayer" controls autoplay loop>
                </video>
            <div class="video-overlay">
                <h2 id="videoTitle">Title</h2>
                <p>Now Watching</p>
            </div>
        </div>
    </div>

    <script>
        // JS to handle the Modal
        const modal = document.getElementById('videoModal');
        const player = document.getElementById('mainPlayer');
        const titleLabel = document.getElementById('videoTitle');

        function openVideo(sourceUrl, title) {
            // In a real scenario, check if file exists, or use dummy URL
            // Using a dummy video for demo purposes:
            player.src = "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4"; 
            
            titleLabel.innerText = title;
            modal.style.display = "flex";
            player.play();
        }

        function closeVideo() {
            modal.style.display = "none";
            player.pause();
            player.src = "";
        }

        // Close modal if clicking outside the phone frame
        window.onclick = function(event) {
            if (event.target == modal) {
                closeVideo();
            }
        }
    </script>
</body>
</html>
