<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>WebApp Control Panel</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg: #0f172a;
            --panel: rgba(255, 255, 255, 0.06);
            --border: rgba(255, 255, 255, 0.12);
            --accent: #22c55e;
            --accent-2: #f59e0b;
            --text: #e2e8f0;
            --muted: #94a3b8;
            --shadow: 0 20px 50px rgba(0, 0, 0, 0.35);
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: 'Manrope', system-ui, -apple-system, sans-serif;
            color: var(--text);
            background: radial-gradient(1200px at 15% 20%, rgba(34, 197, 94, 0.18), transparent 50%),
                        radial-gradient(1000px at 90% 10%, rgba(245, 158, 11, 0.15), transparent 45%),
                        linear-gradient(135deg, #0b1324, #0f172a 55%, #0b162e);
        }

        .page {
            max-width: 1200px;
            margin: 0 auto;
            padding: 32px 20px 48px;
        }

        header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 14px 18px;
            background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 16px;
            box-shadow: var(--shadow);
            backdrop-filter: blur(8px);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 700;
            letter-spacing: 0.4px;
        }

        .logo {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            background: linear-gradient(145deg, var(--accent), var(--accent-2));
            display: grid;
            place-items: center;
            font-weight: 800;
            color: #0b1324;
            box-shadow: 0 12px 25px rgba(34, 197, 94, 0.28);
        }

        nav {
            display: flex;
            gap: 14px;
            flex-wrap: wrap;
        }

        nav a {
            text-decoration: none;
            color: var(--text);
            padding: 8px 12px;
            border-radius: 10px;
            transition: background 0.25s ease, color 0.25s ease;
        }

        nav a:hover, nav a:focus-visible {
            background: rgba(255, 255, 255, 0.07);
            color: #ffffff;
        }

        .actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn {
            border: none;
            border-radius: 12px;
            padding: 10px 14px;
            font-weight: 600;
            cursor: pointer;
            color: #0b1324;
            background: linear-gradient(135deg, var(--accent), #16a34a);
            box-shadow: 0 12px 25px rgba(34, 197, 94, 0.35);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .btn.secondary {
            color: var(--text);
            background: var(--panel);
            border: 1px solid var(--border);
            box-shadow: none;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 16px 30px rgba(34, 197, 94, 0.4);
        }

        main {
            margin-top: 28px;
            display: grid;
            grid-template-columns: 1.2fr 0.8fr;
            gap: 22px;
        }

        .panel {
            background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 18px;
            box-shadow: var(--shadow);
            backdrop-filter: blur(8px);
        }

        .hero {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .hero-text h1 {
            margin: 4px 0 12px;
            font-size: 32px;
            letter-spacing: -0.5px;
        }

        .hero-text p {
            margin: 0 0 18px;
            color: var(--muted);
            line-height: 1.6;
        }

        .chips {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .chip {
            padding: 8px 12px;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid var(--border);
            color: #f8fafc;
            font-weight: 600;
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 12px;
            margin-top: 16px;
        }

        .stat {
            padding: 14px;
            border-radius: 12px;
            background: rgba(15, 23, 42, 0.65);
            border: 1px solid var(--border);
        }

        .stat .label { color: var(--muted); font-size: 13px; margin-bottom: 4px; }
        .stat .value { font-size: 22px; font-weight: 700; }
        .stat .trend { color: var(--accent); font-weight: 600; font-size: 13px; }

        .card {
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 14px;
        }

        .card h3 { margin: 4px 0 10px; font-size: 16px; }
        .card p { margin: 0; color: var(--muted); }

        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
            gap: 12px;
        }

        .action-btn {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 14px;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--border);
            color: var(--text);
            font-weight: 700;
            cursor: pointer;
            transition: transform 0.2s ease, border-color 0.2s ease;
        }

        .action-btn:hover { transform: translateY(-2px); border-color: rgba(34, 197, 94, 0.4); }

        .timeline {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .timeline-item {
            display: grid;
            grid-template-columns: 56px 1fr;
            gap: 10px;
            align-items: center;
            padding: 12px;
            border-radius: 12px;
            border: 1px solid var(--border);
            background: rgba(255, 255, 255, 0.04);
        }

        .badge {
            padding: 6px 10px;
            border-radius: 20px;
            font-weight: 700;
            color: #0b1324;
            background: linear-gradient(135deg, var(--accent), #16a34a);
            text-align: center;
        }

        .note { margin: 4px 0 0; color: var(--muted); }

        .side {
            display: grid;
            gap: 16px;
        }

        .list {
            display: grid;
            gap: 10px;
        }

        .list-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px;
            border-radius: 12px;
            border: 1px solid var(--border);
            background: rgba(255, 255, 255, 0.04);
        }

        .list-item span { color: var(--muted); }
        .progress { color: var(--accent); font-weight: 700; }

        @media (max-width: 960px) {
            main { grid-template-columns: 1fr; }
            .hero { grid-template-columns: 1fr; }
        }

        @media (max-width: 640px) {
            header { flex-direction: column; align-items: flex-start; }
            nav { width: 100%; }
            .actions { width: 100%; }
            .stats { grid-template-columns: repeat(auto-fit, minmax(140px, 1fr)); }
        }
    </style>
</head>
<body>
    <div class="page">
        <header>
            <div class="brand">
                <div class="logo">WA</div>
                <div>
                    <div>WebApp</div>
                    <small style="color: var(--muted);">Control Panel</small>
                </div>
            </div>
            <nav>
                <a href="#">Dashboard</a>
                <a href="#">Projects</a>
                <a href="#">Calendar</a>
                <a href="#">Reports</a>
            </nav>
            <div class="actions">
                <button class="btn secondary">Notify</button>
                <button class="btn">New Entry</button>
            </div>
        </header>

        <main>
            <section class="panel">
                <div class="hero">
                    <div class="hero-text">
                        <p style="color: var(--accent); font-weight: 700; margin: 0 0 4px;">Today’s snapshot</p>
                        <h1>A simple interface built for productive teams</h1>
                        <p>Capture tasks quickly, track progress, and keep everyone aligned. This panel is modern, fast, and mobile-friendly.</p>
                        <div class="chips">
                            <div class="chip">Live status</div>
                            <div class="chip">Shared workspace</div>
                            <div class="chip">Prioritization</div>
                        </div>
                        <div class="stats">
                            <div class="stat">
                                <div class="label">Active projects</div>
                                <div class="value">12</div>
                                <div class="trend">+3 this week</div>
                            </div>
                            <div class="stat">
                                <div class="label">Tasks completed</div>
                                <div class="value">248</div>
                                <div class="trend" style="color: var(--accent-2);">87% success</div>
                            </div>
                            <div class="stat">
                                <div class="label">Pending approvals</div>
                                <div class="value">5</div>
                                <div class="trend">2 critical</div>
                            </div>
                        </div>
                    </div>
                    <div class="card" style="height: 100%; display: flex; flex-direction: column; justify-content: space-between;">
                        <div>
                            <h3>Live feed</h3>
                            <p>Items added in last 24h: 18</p>
                        </div>
                        <div class="timeline">
                            <div class="timeline-item">
                                <div class="badge">09:40</div>
                                <div>
                                    <strong>UI Kit updated</strong>
                                    <div class="note">Figma sync completed successfully.</div>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="badge">11:15</div>
                                <div>
                                    <strong>API v2 beta</strong>
                                    <div class="note">Performance tests are 12% faster.</div>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="badge">14:05</div>
                                <div>
                                    <strong>Mobile release</strong>
                                    <div class="note">Submitted to iOS and Android stores.</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div style="margin-top: 18px; display: grid; gap: 14px;">
                    <div class="quick-actions">
                        <div class="action-btn">New task <span>→</span></div>
                        <div class="action-btn">Add meeting <span>→</span></div>
                        <div class="action-btn">Invite team <span>→</span></div>
                        <div class="action-btn">Upload file <span>→</span></div>
                    </div>
                </div>
            </section>

            <aside class="side">
                <div class="panel">
                    <div class="list">
                        <div class="list-item">
                            <div>
                                <strong>Payment integration</strong>
                                <span>Stripe / iyzico</span>
                            </div>
                            <div class="progress">72%</div>
                        </div>
                        <div class="list-item">
                            <div>
                                <strong>Notification hub</strong>
                                <span>Push & email</span>
                            </div>
                            <div class="progress">54%</div>
                        </div>
                        <div class="list-item">
                            <div>
                                <strong>Analytics dashboard</strong>
                                <span>GA4 + custom events</span>
                            </div>
                            <div class="progress">36%</div>
                        </div>
                    </div>
                </div>
                <div class="panel">
                    <h3 style="margin: 6px 0 12px;">Calendar</h3>
                    <div class="list">
                        <div class="list-item">
                            <div>
                                <strong>Sprint Planning</strong>
                                <span>15 Feb 10:00</span>
                            </div>
                            <div class="badge" style="padding: 6px 12px;">Online</div>
                        </div>
                        <div class="list-item">
                            <div>
                                <strong>Customer Demo</strong>
                                <span>17 Feb 14:30</span>
                            </div>
                            <div class="badge" style="padding: 6px 12px; background: linear-gradient(135deg, var(--accent-2), #d97706);">On-site</div>
                        </div>
                    </div>
                </div>
            </aside>
        </main>
    </div>
</body>
</html>
