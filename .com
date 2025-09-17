<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Au Regard De Bigoudi - Accueil</title>
  <style>
    body {
      margin: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5f0e6; /* beige en fond */
      color: #333;
    }
    header {
      position: relative;
      background-color: #1b3d2f;
      color: white;
      padding: 20px;
      text-align: center;
      background-image: url('téléchargement.jpg');
      background-size: cover;
      background-position: center;
      overflow: hidden;
    }
    header img.logo {
      max-width: 250px;
      margin-bottom: 10px;
      position: relative;
      z-index: 2;
    }
    header::before, header::after {
      content: url('monstera.png'); /* image de feuille monstera à ajouter */
      position: absolute;
      top: 10px;
      width: 120px;
      height: auto;
      opacity: 0.8;
      z-index: 1;
    }
    header::before {
      left: 10px;
    }
    header::after {
      right: 10px;
      transform: scaleX(-1);
    }
    nav {
      display: flex;
      justify-content: center;
      gap: 20px;
      margin-top: 10px;
      position: relative;
      z-index: 2;
    }
    nav a {
      color: white;
      text-decoration: none;
      font-weight: bold;
    }
    nav a:hover {
      text-decoration: underline;
    }
    section {
      padding: 60px 20px;
      max-width: 1000px;
      margin: auto;
    }
    .hero {
      background: url('téléchargement.jpg') center/cover no-repeat;
      color: black; /* texte en noir */
      text-align: center;
      padding: 120px 20px;
      border-radius: 20px;
    }
    .hero h1 {
      font-size: 3em;
      margin-bottom: 20px;
      text-shadow: 1px 1px 3px rgba(255,255,255,0.5);
    }
    .hero p {
      font-size: 1.2em;
      font-weight: 500;
    }
    .hero button {
      margin-top: 20px;
      padding: 15px 30px;
      background-color: #1b3d2f;
      color: white;
      border: none;
      border-radius: 12px;
      font-size: 1.1em;
      cursor: pointer;
    }
    .hero button:hover {
      background-color: #145c3d;
    }
    .services {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
    }
    .card {
      background-color: #f0ede7;
      border-radius: 12px;
      padding: 20px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      text-align: center;
      border: 2px solid #b5cbb6;
    }
    .card h3 {
      color: #1b3d2f;
    }
    .card p {
      margin: 8px 0;
    }
    .apropos-content {
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      gap: 20px;
    }
    .apropos-content img {
      max-width: 250px;
      border-radius: 20px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }
    footer {
      position: relative;
      background-color: #1b3d2f;
      color: white;
      text-align: center;
      padding: 40px 20px;
      margin-top: 40px;
      background-image: url('téléchargement.jpg');
      background-size: cover;
      background-position: center;
      overflow: hidden;
    }
    footer p {
      background-color: rgba(0,0,0,0.5);
      display: inline-block;
      padding: 5px 15px;
      border-radius: 10px;
      position: relative;
      z-index: 2;
    }
    footer::before, footer::after {
      content: url('monstera.png');
      position: absolute;
      bottom: 10px;
      width: 100px;
      height: auto;
      opacity: 0.7;
      z-index: 1;
    }
    footer::before {
      left: 10px;
    }
    footer::after {
      right: 10px;
      transform: scaleX(-1);
    }
    form {
      display: flex;
      flex-direction: column;
      gap: 10px;
      max-width: 500px;
      margin: auto;
    }
    input, textarea, button {
      padding: 10px;
      border-radius: 8px;
      border: 1px solid #ccc;
      font-size: 1em;
    }
    button {
      background-color: #1b3d2f;
      color: white;
      border: none;
      cursor: pointer;
    }
    button:hover {
      background-color: #145c3d;
    }
    .contact-info {
      text-align: center;
      margin: 30px 0;
      font-size: 1.1em;
      line-height: 1.6;
    }
    .contact-btn {
      display: block;
      margin: 20px auto;
      padding: 15px 30px;
      background-color: #1b3d2f;
      color: white;
      border: none;
      border-radius: 12px;
      font-size: 1.1em;
      cursor: pointer;
      text-decoration: none;
      text-align: center;
    }
    .contact-btn:hover {
      background-color: #145c3d;
    }
  </style>
</head>
<body>
  <header>
    <img src="Au regard de Bidoudi (Logo).png" alt="Logo Au Regard De Bigoudi" class="logo">
    <nav>
      <a href="#accueil">Accueil</a>
      <a href="#services">Services</a>
      <a href="#apropos">À propos</a>
      <a href="#contact">Contact</a>
    </nav>
  </header>

  <section class="hero" id="accueil">
    <h1>Sublimez votre regard avec Au Regard De Bigoudi</h1>
    <p>Rehaussement de cils, extensions, volume russe et plus encore...</p>
    <button onclick="window.location.href='https://calendly.com/au-regard-de-bigoudi'">Réserver en ligne</button>
  </section>

  <section id="services">
    <h2>Mes Services</h2>
    <div class="services">
      <div class="card">
        <h3>Rehaussement de Cils</h3>
        <p>Durée : 1h</p>
        <p>Prix : 45€</p>
      </div>
      <div class="card">
        <h3>Pose Cil à Cil</h3>
        <p>Durée : 2h</p>
        <p>Prix : 40€</p>
      </div>
      <div class="card">
        <h3>Remplissage Cil à Cil (3 semaines)</h3>
        <p>Durée : 2h</p>
        <p>Prix : 30€</p>
      </div>
      <div class="card">
        <h3>Pose Volume Russe</h3>
        <p>Durée : 3h</p>
        <p>Prix : 50€</p>
      </div>
      <div class="card">
        <h3>Remplissage Volume Russe (3 semaines)</h3>
        <p>Durée : 3h</p>
        <p>Prix : 45€</p>
      </div>
      <div class="card">
        <h3>Browlift</h3>
        <p>Durée : 1h30</p>
        <p>Prix : 30€</p>
      </div>
    </div>
  </section>

  <section id="apropos">
    <h2>À propos de moi</h2>
    <div class="apropos-content">
      <img src="image2.jpeg" alt="Photo de la technicienne de cils">
      <p>Je suis une femme de 25 ans passionnée par les extensions de cils. Autodidacte, j’ai appris à perfectionner mon art avec patience et détermination. Mon objectif est de transmettre ma passion et de sublimer le regard de chaque personne qui me fait confiance. Chez <strong>Au Regard De Bigoudi</strong>, chaque prestation est réalisée avec soin, douceur et professionnalisme afin de révéler toute la beauté de votre regard.</p>
    </div>
  </section>

  <section id="contact">
    <h2>Contact</h2>
    <div class="contact-info">
      <p><strong>Au Regard De Bigoudi</strong><br>
      Maëva Le Cosquer<br>
      2 Bis Rue Henri Poincaré,<br>
      29200 Brest<br>
      Téléphone : 07.82.01.55.29</p>
    </div>
    <form>
      <input type="text" placeholder="Votre nom" required>
      <input type="email" placeholder="Votre email" required>
      <textarea placeholder="Votre message" rows="5" required></textarea>
      <button type="submit">Envoyer</button>
    </form>
    <a href="https://calendly.com/au-regard-de-bigoudi" class="contact-btn">Prendre rendez-vous</a>
  </section>

  <footer>
    <p>© 2025 Au Regard De Bigoudi - Tous droits réservés</p>
  </footer>
</body>
</html>
