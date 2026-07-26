# Next Stage Software Portfolio - SPA Website Plan

This document outlines the architecture, design references, development phases, and structural components of the **Next Stage Software** single-page application (SPA) portfolio. It is inspired by the modern, premium feel of `portfolio.marcelinestudios.com`.

---

## 👥 Members & Team Structure

We have three core members at Next Stage Software. We will display them on the website with profile cards using their official hosted photos:
1. **Jarir Ahmed** — Co-Founder / Core Software Engineer
   * Photo: `https://nextstagesoftware.com/storage/image/lmehA870CzhyNfsZTyGAVuZley0T23KltVofcKO4.jpg`
   * WhatsApp Contact: `+8801615406040` (`https://wa.me/8801615406040`)
2. **Tasnia Onty** — Co-Founder / Core Software Engineer
   * Photo: `https://nextstagesoftware.com/storage/image/fSIMaAKQrvN3PYYFwoXwwtxWf2RT0LeatSGI720g.jpg`
   * WhatsApp Contact: `+8801805109414` (`https://wa.me/8801805109414`)
3. **Sazid Rana** — Co-Founder / Core Software Engineer
   * Photo: `https://nextstagesoftware.com/storage/image/avOAorpcx0AT8L69T5wfBXyD2MTmtsb7Vo0wep1T.jpg`
   * WhatsApp Contact: `+8801721886307` (`https://wa.me/8801721886307`)

*Note: All team member profile cards will feature direct WhatsApp buttons linkable back to their personal numbers.*

---

## 📞 Contact Information & Primary CTA

* **Primary CTA Channel**: WhatsApp
* **Primary Contact Link**: `https://wa.me/8801615406040` (WhatsApp: **+8801615406040**)
* **Action Trigger**: Replaces the reference WhatsApp number in all main hero and header CTA buttons ("Start a Project", "Contact Us").
* **Multiple Contact Directory**: The dedicated contact/footer section will offer direct WhatsApp links to all 3 members (Jarir, Tasnia, and Sazid) for flexible contact options, while the global main CTA buttons will continue to route directly to the main primary number (**Jarir's**).

---

## 🎨 Design Theme & Core Pillars

* **Color Palette**: Dark Slate and Blue/Indigo premium glow scheme.
  * Base Background: Rich dark slate `#0b0f19` (Tailwind `slate-950`)
  * Container Cards: Glassmorphic translucent slate with backdrop blur and low-opacity borders
  * Accent Colors: Cyan (`#38bdf8`), Indigo (`#818cf8`), and Violet gradients
* **Typography**: Clean sans-serif headings and body text (`Inter` or system-sans).
* **Interactivity**: Fluid user controls (dynamic filtering and overlay modals) driven by **Alpine.js**. No page refreshes.

---

## 🧱 Key Structure & Sections

### 1. Navigation Header
* Glassmorphism background sticky-fixed navbar (`backdrop-blur-md`).
* Logo/Branding on the left: **Next Stage Software**.
* Quick CTA on the right: "Start a Project".

### 2. Premium Hero Section
* A centered, attention-grabbing section.
* High-impact badge indicator: `Coming Soon` or `Available for Work`.
* Custom gradient-filled main heading replicating: *"We Build Web & Apps That Help SMBs Grow"*.
* Minimal subtext showing agency locations (e.g., Bangladesh, International, etc.).
* Main Call-to-Action buttons (e.g., Contact Us, View Work).

### 3. Infinite Smooth-Scrolling Marquees
Replicating the marquee style of the reference site with seamless loop transitions:
* **Marquee 1**: Brands and Client types we serve ("Trusted by clients...").
* **Marquee 2**: Infinite horizontal ticker containing our specializations (e.g., Healthcare, E-commerce, AI Integration, Enterprise, SaaS, EdTech, Corporate).

### 4. Stat Grid Metrics
A clean 5-column or 4-column metric grid displaying team values:
* **Live Projects**: `22+`
* **Countries Served**: `8+`
* **Active Experience**: `5+ Years`
* **On-time Delivery Rate**: `100%`

### 5. Filterable Portfolio / Work Grid
The core interactive feature of the SPA:
* **Alpine.js-powered Category Filter Buttons**: "All Projects", "E-Commerce", "Virtual Metaverses & Gaming", "Media & Entertainment", "SaaS & Corporate".
* **Portfolio Project Candidates**: We will populate the grid using case studies adapted from the rich candidates located in `/home/jarir-ahmed/Documents/Portfolio_Candidates/Portfolio_Websites` (e.g., **Allbirds**, **SecondLife**, **Casper**, **BuzzFeed**, **Gizmodo**, **Rent The Runway**, etc.).
* **Animated Transition Grid**: Filtered projects fade in/out smoothly.
* **Modal Popup details**: Clicking on a project card triggers an immersive full-screen overlay dialog showing:
  * Detailed description of project goals, features, and achievements.
  * Technology badges (e.g., React, Next.js, jQuery, Tailwind CSS).
  * Direct "Live Demo" and "Details" buttons.

### 6. Interactive Contact Footer & Socials
* Beautiful contact form / action-oriented links.
* Integration of social handles, GitHub, and email paths.

---

## 🛠️ Technology Stack (Lightweight, Deployable to GitHub Pages)

* **UI Engine**: Pure Semantic HTML5 elements.
* **Styling Framework**: Tailwind CSS (Tailwind CDN) for utility-first responsive layout.
* **Interactivity & State**: Alpine.js (Alpine CDN) to handle modal states, filtering arrays, and mobile navbar toggles.
* **Data Storage (Serverless)**: Structured **JSON database file** (`data.json`) storing all dynamic content including project portfolios, member lists, skills, and categories. This makes content updates trivial without altering the core HTML structure.
* **Icons**: Lucide Icons or FontAwesome via CDN.
* **Continuous Integration**: GitHub Pages for effortless zero-cost web hosting of static site assets.

---

## 🚀 Scripts & Local Hosting

### 1. `start.sh`
To simplify local previewing and development, a shell script `start.sh` will be included in the repository. Running this script will immediately spin up a local lightweight web server serving the project on port `8000`:
```bash
#!/bin/bash
echo "Starting local server for Next Stage Software portfolio..."
python3 -m http.server 8000
```

---

## 📈 Phase-by-Phase Roadmap

### Phase 1: Local Development Sandbox
1. Setup a clean structure inside `/home/jarir-ahmed/Documents/CodeForces/nextstagesoftware.github.io/`.
2. Create the JSON data file (`data.json`) containing projects, members, and details.
3. Configure `start.sh` and make it executable (`chmod +x start.sh`).
4. Configure basic CSS loops for marquee tickers.
5. Launch local python server to test visual structure on `http://localhost:8000`.

### Phase 2: Populate Content & Details
1. Incorporate team members: **Jarir Ahmed**, **Tasnia Onty**, and **Sazid Rana** (with official photos and specific direct WhatsApp contact links) inside `data.json`.
2. Configure active main WhatsApp CTA channel: `https://wa.me/8801615406040` (WhatsApp number **+8801615406040**).
3. Select and adapt premier candidate case studies from `/home/jarir-ahmed/Documents/Portfolio_Candidates/Portfolio_Websites` (e.g., **SecondLife**, **Allbirds**, **Casper**, **BuzzFeed**) to showcase Next Stage Software's building capabilities, format them as JSON entries.
4. Hook up details modal, member details, direct communication channels, and category filter behaviors.

### Phase 3: Final Polish & Deploy
1. Ensure full mobile-responsiveness.
2. Execute production push (`git push origin main`) to deploy live.
