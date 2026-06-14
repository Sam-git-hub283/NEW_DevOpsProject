<%@ taglib prefix="tagfiles" tagdir="/WEB-INF/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <title>Hi I'm Sam — DevOps Engineer at LTM</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Playfair+Display:wght@700;900&display=swap" rel="stylesheet"/>
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --cream: #FAF8F3;
      --dark: #1A1A2E;
      --dark2: #16213E;
      --accent: #E8501A;
      --accent2: #F4A261;
      --gold: #E9C46A;
      --sage: #2D6A4F;
      --sage-light: #52B788;
      --white: #FFFFFF;
      --text-muted: #6B6B7B;
      --border: rgba(0,0,0,0.08);
    }

    html { scroll-behavior: smooth; }

    body {
      font-family: 'Inter', sans-serif;
      background: var(--cream);
      color: var(--dark);
      overflow-x: hidden;
    }

    /* ─── NAV ─── */
    nav {
      position: fixed;
      top: 0; left: 0; right: 0;
      z-index: 100;
      background: rgba(250,248,243,0.92);
      backdrop-filter: blur(16px);
      border-bottom: 1px solid var(--border);
    }
    .nav-inner {
      max-width: 1100px;
      margin: 0 auto;
      padding: 0 32px;
      height: 68px;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    .nav-logo {
      font-family: 'Playfair Display', serif;
      font-size: 22px;
      font-weight: 700;
      color: var(--dark);
      text-decoration: none;
      letter-spacing: -0.5px;
    }
    .nav-logo span { color: var(--accent); }
    .nav-links {
      display: flex;
      gap: 36px;
      list-style: none;
    }
    .nav-links a {
      font-size: 14px;
      font-weight: 500;
      color: var(--text-muted);
      text-decoration: none;
      letter-spacing: 0.02em;
      transition: color 0.2s;
    }
    .nav-links a:hover { color: var(--accent); }
    .nav-cta {
      background: var(--dark);
      color: var(--white) !important;
      padding: 10px 20px;
      border-radius: 8px;
      font-size: 13px !important;
      font-weight: 600 !important;
      transition: background 0.2s !important;
    }
    .nav-cta:hover { background: var(--accent) !important; color: var(--white) !important; }

    /* ─── HERO ─── */
    .hero {
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      text-align: center;
      padding: 120px 32px 80px;
      position: relative;
      overflow: hidden;
    }
    .hero-bg {
      position: absolute;
      inset: 0;
      background:
        radial-gradient(ellipse 80% 60% at 50% 0%, rgba(232,80,26,0.07) 0%, transparent 70%),
        radial-gradient(ellipse 60% 40% at 80% 80%, rgba(82,183,136,0.06) 0%, transparent 60%);
      pointer-events: none;
    }
    .hero-badge {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      background: rgba(232,80,26,0.1);
      color: var(--accent);
      border: 1px solid rgba(232,80,26,0.2);
      border-radius: 100px;
      padding: 6px 16px;
      font-size: 12px;
      font-weight: 600;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      margin-bottom: 32px;
    }
    .hero-badge-dot {
      width: 6px; height: 6px;
      background: var(--accent);
      border-radius: 50%;
      animation: pulse 2s infinite;
    }
    @keyframes pulse {
      0%, 100% { opacity: 1; }
      50% { opacity: 0.3; }
    }
    .hero h1 {
      font-family: 'Playfair Display', serif;
      font-size: clamp(52px, 8vw, 96px);
      font-weight: 900;
      line-height: 1.0;
      letter-spacing: -2px;
      color: var(--dark);
      margin-bottom: 24px;
      position: relative;
    }
    .hero h1 em {
      font-style: normal;
      color: var(--accent);
    }
    .hero-sub {
      font-size: 20px;
      color: var(--text-muted);
      font-weight: 300;
      line-height: 1.6;
      max-width: 520px;
      margin: 0 auto 48px;
    }
    .hero-actions {
      display: flex;
      gap: 16px;
      align-items: center;
      flex-wrap: wrap;
      justify-content: center;
    }
    .btn-primary {
      background: var(--accent);
      color: var(--white);
      padding: 16px 32px;
      border-radius: 10px;
      font-size: 16px;
      font-weight: 600;
      text-decoration: none;
      transition: all 0.2s;
      border: none;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 8px;
    }
    .btn-primary:hover {
      background: #C73E0D;
      transform: translateY(-1px);
      box-shadow: 0 8px 24px rgba(232,80,26,0.3);
    }
    .btn-secondary {
      background: transparent;
      color: var(--dark);
      padding: 16px 32px;
      border-radius: 10px;
      font-size: 16px;
      font-weight: 500;
      text-decoration: none;
      border: 1.5px solid var(--border);
      transition: all 0.2s;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 8px;
    }
    .btn-secondary:hover {
      border-color: var(--dark);
      background: var(--dark);
      color: var(--white);
    }
    .hero-stats {
      display: flex;
      gap: 48px;
      margin-top: 80px;
      padding-top: 48px;
      border-top: 1px solid var(--border);
    }
    .stat-item { text-align: center; }
    .stat-num {
      font-family: 'Playfair Display', serif;
      font-size: 36px;
      font-weight: 700;
      color: var(--dark);
      line-height: 1;
    }
    .stat-label {
      font-size: 13px;
      color: var(--text-muted);
      margin-top: 4px;
      font-weight: 400;
    }

    /* ─── TOGGLE BAR ─── */
    .toggle-section {
      background: var(--dark);
      padding: 20px 32px;
    }
    .toggle-inner {
      max-width: 1100px;
      margin: 0 auto;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }
    .toggle-label {
      color: rgba(255,255,255,0.5);
      font-size: 13px;
      font-weight: 400;
    }
    .toggle-pill {
      display: flex;
      background: rgba(255,255,255,0.08);
      border-radius: 8px;
      padding: 4px;
      gap: 4px;
    }
    .toggle-btn {
      padding: 8px 20px;
      border-radius: 6px;
      font-size: 14px;
      font-weight: 500;
      cursor: pointer;
      border: none;
      transition: all 0.2s;
      color: rgba(255,255,255,0.5);
      background: transparent;
    }
    .toggle-btn.active-hate {
      background: var(--accent);
      color: var(--white);
    }
    .toggle-btn.active-love {
      background: var(--sage-light);
      color: var(--white);
    }

    /* ─── PANELS ─── */
    #view-hate, #view-love { display: block; }
    #view-love { display: none; }

    /* ─── FEATURES SECTION ─── */
    .section {
      padding: 100px 32px;
    }
    .section-inner {
      max-width: 1100px;
      margin: 0 auto;
    }
    .section-tag {
      font-size: 11px;
      font-weight: 700;
      letter-spacing: 0.12em;
      text-transform: uppercase;
      color: var(--accent);
      margin-bottom: 12px;
    }
    .section-title {
      font-family: 'Playfair Display', serif;
      font-size: clamp(32px, 4vw, 52px);
      font-weight: 700;
      line-height: 1.1;
      letter-spacing: -1px;
      color: var(--dark);
      margin-bottom: 16px;
    }
    .section-sub {
      font-size: 17px;
      color: var(--text-muted);
      font-weight: 300;
      line-height: 1.7;
      max-width: 520px;
    }

    /* ─── FEATURE CARDS ─── */
    .features-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 24px;
      margin-top: 60px;
    }
    .feature-card {
      background: var(--white);
      border: 1px solid var(--border);
      border-radius: 16px;
      padding: 32px;
      transition: all 0.25s;
      position: relative;
      overflow: hidden;
    }
    .feature-card::before {
      content: '';
      position: absolute;
      inset: 0;
      border-radius: 16px;
      background: linear-gradient(135deg, rgba(232,80,26,0.04) 0%, transparent 60%);
      opacity: 0;
      transition: opacity 0.25s;
    }
    .feature-card:hover { transform: translateY(-4px); box-shadow: 0 20px 48px rgba(0,0,0,0.08); }
    .feature-card:hover::before { opacity: 1; }
    .feature-icon {
      width: 48px; height: 48px;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 22px;
      margin-bottom: 20px;
    }
    .icon-hate { background: rgba(232,80,26,0.1); }
    .icon-love { background: rgba(82,183,136,0.1); }
    .feature-card h3 {
      font-size: 18px;
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 10px;
      letter-spacing: -0.3px;
    }
    .feature-card p {
      font-size: 14px;
      color: var(--text-muted);
      line-height: 1.7;
      font-weight: 400;
    }
    .feature-link {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      font-size: 13px;
      font-weight: 600;
      text-decoration: none;
      margin-top: 20px;
      transition: gap 0.2s;
    }
    .hate-link { color: var(--accent); }
    .love-link { color: var(--sage-light); }
    .feature-link:hover { gap: 10px; }

    /* ─── SPLIT SECTION ─── */
    .split-section {
      padding: 100px 32px;
    }
    .split-inner {
      max-width: 1100px;
      margin: 0 auto;
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 80px;
      align-items: center;
    }
    .split-inner.reverse { direction: rtl; }
    .split-inner.reverse > * { direction: ltr; }
    .split-visual {
      border-radius: 20px;
      overflow: hidden;
      aspect-ratio: 4/3;
      position: relative;
    }
    .split-visual-hate {
      background: linear-gradient(135deg, #1A1A2E 0%, #E8501A 100%);
    }
    .split-visual-love {
      background: linear-gradient(135deg, #1A1A2E 0%, #2D6A4F 100%);
    }
    .visual-decoration {
      position: absolute;
      inset: 0;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 120px;
      opacity: 0.18;
      user-select: none;
    }
    .visual-card {
      position: absolute;
      bottom: 24px; left: 24px; right: 24px;
      background: rgba(255,255,255,0.12);
      backdrop-filter: blur(12px);
      border: 1px solid rgba(255,255,255,0.2);
      border-radius: 12px;
      padding: 16px 20px;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    .visual-card-title { color: white; font-size: 15px; font-weight: 600; }
    .visual-card-sub { color: rgba(255,255,255,0.6); font-size: 12px; margin-top: 2px; }
    .badge-snake {
      padding: 6px 12px;
      border-radius: 6px;
      font-size: 12px;
      font-weight: 700;
    }
    .badge-danger { background: rgba(232,80,26,0.9); color: white; }
    .badge-safe { background: rgba(82,183,136,0.9); color: white; }

    /* ─── CTA BAND ─── */
    .cta-band {
      margin: 0 32px;
      background: var(--dark);
      border-radius: 24px;
      padding: 80px 64px;
      text-align: center;
      position: relative;
      overflow: hidden;
    }
    .cta-band::before {
      content: '';
      position: absolute;
      inset: 0;
      background: radial-gradient(ellipse 60% 80% at 50% 0%, rgba(232,80,26,0.18) 0%, transparent 70%);
      pointer-events: none;
    }
    .cta-band h2 {
      font-family: 'Playfair Display', serif;
      font-size: clamp(32px, 4vw, 52px);
      font-weight: 700;
      color: var(--white);
      margin-bottom: 16px;
      line-height: 1.1;
      position: relative;
    }
    .cta-band p {
      color: rgba(255,255,255,0.55);
      font-size: 17px;
      font-weight: 300;
      margin-bottom: 40px;
      position: relative;
    }

    /* ─── FOOTER ─── */
    footer {
      padding: 48px 32px;
      border-top: 1px solid var(--border);
      margin-top: 80px;
    }
    .footer-inner {
      max-width: 1100px;
      margin: 0 auto;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    .footer-logo {
      font-family: 'Playfair Display', serif;
      font-size: 18px;
      font-weight: 700;
      color: var(--dark);
      text-decoration: none;
    }
    .footer-logo span { color: var(--accent); }
    .footer-links {
      display: flex;
      gap: 28px;
      list-style: none;
    }
    .footer-links a {
      font-size: 13px;
      color: var(--text-muted);
      text-decoration: none;
      transition: color 0.2s;
    }
    .footer-links a:hover { color: var(--accent); }
    .footer-credit {
      font-size: 12px;
      color: var(--text-muted);
    }

    /* ─── HATE VIEW specific ─── */
    .hate-accent { color: var(--accent); }
    .hate-section-tag { color: var(--accent); }

    /* ─── LOVE VIEW specific ─── */
    .love-section-tag { color: var(--sage-light); }
    .love-accent { color: var(--sage-light); }
    .love-card:hover { box-shadow: 0 20px 48px rgba(45,106,79,0.1); }

    @media (max-width: 768px) {
      .features-grid { grid-template-columns: 1fr; }
      .split-inner { grid-template-columns: 1fr; gap: 40px; }
      .split-inner.reverse { direction: ltr; }
      .hero-stats { gap: 24px; }
      .nav-links { display: none; }
      .cta-band { padding: 48px 32px; }
      .footer-inner { flex-direction: column; gap: 24px; text-align: center; }
    }
  </style>
</head>
<body>

<!-- NAV -->
<nav>
  <div class="nav-inner">
    <a href="#" class="nav-logo">Sam.<span>DevOps</span></a>
    <ul class="nav-links">
      <li><a href="#browse">Browse</a></li>
      <li><a href="#search">Search</a></li>
      <li><a href="#contribute">Contribute</a></li>
      <li><a href="#contribute" class="nav-cta">Add a Movie</a></li>
    </ul>
  </div>
</nav>

<!-- HERO -->
<section class="hero">
  <div class="hero-bg"></div>
  <div class="hero-badge">
    <span class="hero-badge-dot"></span>
    Snake Intelligence Database
  </div>
  <h1>Hi, I'm <em>Sam</em></h1>
  <p class="hero-sub">DevOps Engineer at <strong style="font-weight:600;color:var(--dark)">LTM</strong> — automating pipelines, shipping infrastructure, and keeping systems running at scale.</p>
  <div class="hero-actions">
    <a href="#search" class="btn-primary">Search a Movie &rarr;</a>
    <a href="#browse" class="btn-secondary">Browse Safe Films</a>
  </div>
  <div class="hero-stats">
    <div class="stat-item">
      <div class="stat-num">4,200+</div>
      <div class="stat-label">Movies Reviewed</div>
    </div>
    <div class="stat-item">
      <div class="stat-num">98%</div>
      <div class="stat-label">Accuracy Rate</div>
    </div>
    <div class="stat-item">
      <div class="stat-num">12k</div>
      <div class="stat-label">Community Members</div>
    </div>
  </div>
</section>

<!-- TOGGLE -->
<div class="toggle-section">
  <div class="toggle-inner">
    <span class="toggle-label">I am a snake</span>
    <div class="toggle-pill">
      <button class="toggle-btn active-hate" onclick="switchView('hate')">🙈 Hater</button>
      <button class="toggle-btn" onclick="switchView('love')">🐍 Lover</button>
    </div>
    <span class="toggle-label">and I need to</span>
  </div>
</div>

<!-- HATE VIEW -->
<div id="view-hate">
  <section class="section" id="browse">
    <div class="section-inner">
      <p class="section-tag hate-section-tag">For Snake Haters</p>
      <h2 class="section-title">Find <em style="color:var(--accent);font-style:normal;">Snake-Free</em> Movies</h2>
      <p class="section-sub">Curated for those who want their evening entertainment without any unwanted reptile surprises.</p>
      <div class="features-grid">
        <div class="feature-card">
          <div class="feature-icon icon-hate">🎬</div>
          <h3>Browse Safe Films</h3>
          <p>Explore our certified snake-free movie list. Every title has been vetted by our community so you can relax and enjoy without worry. Great for kids, the skittish, and field mice.</p>
          <a href="movies" class="feature-link hate-link">Browse movies &rarr;</a>
        </div>
        <div class="feature-card">
          <div class="feature-icon icon-hate">🔍</div>
          <h3>Search Any Title</h3>
          <p>Got a specific movie in mind? Our instant search will tell you exactly what to expect — including when snakes appear and how alarming the encounter is.</p>
          <a href="search" class="feature-link hate-link">Search now &rarr;</a>
        </div>
        <div class="feature-card">
          <div class="feature-icon icon-hate">⚠️</div>
          <h3>Warn Others</h3>
          <p>Watched something with an unexpected snake? Log the sighting and protect fellow haters. Include timestamps, threat level, and casualty counts for maximum helpfulness.</p>
          <a href="add" class="feature-link hate-link">Add a movie &rarr;</a>
        </div>
      </div>
    </div>
  </section>

  <section class="split-section">
    <div class="split-inner">
      <div>
        <p class="section-tag hate-section-tag">Why We Exist</p>
        <h2 class="section-title">No More Surprise Snakes</h2>
        <p class="section-sub" style="margin-bottom:24px">You wouldn't let a snake into your house — so why let one ambush you on screen? We believe movie night should be a safe, snake-free experience for those who need it.</p>
        <p class="section-sub">Our community of dedicated viewers watches so you don't have to be caught off guard. Every sighting is catalogued with care.</p>
        <a href="movies" class="btn-primary" style="margin-top:32px;display:inline-flex">View Snake-Free List &rarr;</a>
      </div>
      <div class="split-visual split-visual-hate">
        <div class="visual-decoration">🚫</div>
        <div class="visual-card">
          <div>
            <div class="visual-card-title">Snakes on a Plane (2006)</div>
            <div class="visual-card-sub">Samuel L. Jackson · Action/Thriller</div>
          </div>
          <span class="badge-snake badge-danger">🐍 SNAKES</span>
        </div>
      </div>
    </div>
  </section>
</div>

<!-- LOVE VIEW -->
<div id="view-love" style="display:none">
  <section class="section">
    <div class="section-inner">
      <p class="section-tag love-section-tag">For Snake Lovers</p>
      <h2 class="section-title">Find <em style="color:var(--sage-light);font-style:normal;">Snake-Filled</em> Movies</h2>
      <p class="section-sub">Celebrate our scaled companions on screen. Find every film that gives snakes the starring role they deserve.</p>
      <div class="features-grid">
        <div class="feature-card love-card">
          <div class="feature-icon icon-love">🎬</div>
          <h3>Browse Snake Films</h3>
          <p>Explore our certified snake-ful movie list. Every title has been vetted by our community so you can find exactly the reptilian content you crave. Great for the brave and mongeese.</p>
          <a href="movies" class="feature-link love-link">Browse movies &rarr;</a>
        </div>
        <div class="feature-card love-card">
          <div class="feature-icon icon-love">🔍</div>
          <h3>Search Any Title</h3>
          <p>Got a specific movie in mind? Our instant search will confirm snake presence — including screen time, species sightings, and the general magnificence of the encounters.</p>
          <a href="search" class="feature-link love-link">Search now &rarr;</a>
        </div>
        <div class="feature-card love-card">
          <div class="feature-icon icon-love">📣</div>
          <h3>Spread the Word</h3>
          <p>Watched something with spectacular snake content? Log it and guide fellow enthusiasts to their next great reptilian experience. The more detail, the better.</p>
          <a href="add" class="feature-link love-link">Add a movie &rarr;</a>
        </div>
      </div>
    </div>
  </section>

  <section class="split-section">
    <div class="split-inner">
      <div>
        <p class="section-tag love-section-tag">Why We Exist</p>
        <h2 class="section-title">Celebrate Serpents on Screen</h2>
        <p class="section-sub" style="margin-bottom:24px">You'd let a snake into your house — so of course you want them on your screen too. We celebrate every cinematic snake appearance with the appreciation it deserves.</p>
        <p class="section-sub">Our community documents every slither, every hiss, and every glorious close-up so fellow enthusiasts never miss a moment.</p>
        <a href="movies" class="btn-primary" style="margin-top:32px;display:inline-flex;background:var(--sage);">Find Snake Films &rarr;</a>
      </div>
      <div class="split-visual split-visual-love">
        <div class="visual-decoration">🐍</div>
        <div class="visual-card">
          <div>
            <div class="visual-card-title">Anaconda (1997)</div>
            <div class="visual-card-sub">Jon Voight · Adventure/Horror</div>
          </div>
          <span class="badge-snake badge-safe">🐍 VERIFIED</span>
        </div>
      </div>
    </div>
  </section>
</div>

<!-- CTA BAND -->
<div id="contribute" style="padding: 0 0 100px;">
  <div class="cta-band">
    <h2>Help Build the Database</h2>
    <p>Every review matters. Join 12,000+ movie watchers keeping the snake record straight.</p>
    <div style="display:flex;gap:16px;justify-content:center;flex-wrap:wrap;position:relative">
      <a href="add" class="btn-primary">Add a Movie &rarr;</a>
      <a href="search" class="btn-secondary" style="border-color:rgba(255,255,255,0.2);color:white;">Search Database</a>
    </div>
  </div>
</div>

<!-- FOOTER -->
<footer>
  <div class="footer-inner">
    <a href="#" class="footer-logo">Sam.<span>DevOps</span></a>
    <ul class="footer-links">
      <li><a href="movies">Browse</a></li>
      <li><a href="search">Search</a></li>
      <li><a href="add">Contribute</a></li>
    </ul>
    <div class="footer-credit">Built by Samarth Kasu · LTM DevOps</div>
  </div>
</footer>

<script>
  function switchView(view) {
    const hateEl = document.getElementById('view-hate');
    const loveEl = document.getElementById('view-love');
    const btns = document.querySelectorAll('.toggle-btn');
    if (view === 'hate') {
      hateEl.style.display = 'block';
      loveEl.style.display = 'none';
      btns[0].className = 'toggle-btn active-hate';
      btns[1].className = 'toggle-btn';
    } else {
      hateEl.style.display = 'none';
      loveEl.style.display = 'block';
      btns[0].className = 'toggle-btn';
      btns[1].className = 'toggle-btn active-love';
    }
  }
</script>
</body>
</html>















